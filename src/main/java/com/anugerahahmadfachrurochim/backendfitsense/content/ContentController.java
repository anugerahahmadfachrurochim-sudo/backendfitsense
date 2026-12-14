package com.anugerahahmadfachrurochim.backendfitsense.content;

import com.anugerahahmadfachrurochim.backendfitsense.localization.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/content")
public class ContentController {

    private final ContentRepository repository;
    private final ContentMapper mapper;

    public ContentController(ContentRepository repository, ContentMapper mapper) {
        this.repository = repository;
        this.mapper = mapper;
    }

    @GetMapping("/settings")
    public LocalizedContentPage settings(
            HttpServletRequest request, @RequestParam(required = false) String page) {
        String requestedLocale = LocaleSupport.code(request);
        List<LocalizedContentRow> rows = repository.settings(requestedLocale, page);
        boolean fallback = false;
        if (rows.isEmpty() && !"id".equals(requestedLocale)) {
            fallback = true;
            rows = repository.settings("id", page);
        }
        return mapper.page(requestedLocale, fallback, page, rows);
    }

    @GetMapping("/text")
    public AppTextBundle text(
            HttpServletRequest request, @RequestParam(required = false) String page) {
        return mapper.bundle(page, repository.appText(page));
    }
}
