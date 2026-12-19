package com.anugerahahmadfachrurochim.backendfitsense.services;

import java.util.Locale;

import org.springframework.stereotype.Component;

/**
 * Bilingual copy for the deterministic insight rules.
 */
@Component
public class InsightsText {

    public String t(String locale, String id, String en) {
        return "en".equals(locale) ? en : id;
    }

    public String disclaimer(String locale) {
        return t(
                locale,
                "Informasi ini bersifat edukatif dan bukan diagnosis medis. Konsultasikan dengan tenaga kesehatan profesional.",
                "This information is educational and not a medical diagnosis. Consult a healthcare professional.");
    }

    public String moveMoreTitle(String locale) {
        return t(locale, "Tingkatkan aktivitas mingguan", "Increase weekly activity");
    }

    public String moveMoreSummary(String locale, int minutes) {
        return "en".equals(locale)
                ? "You were active for %d minutes in the last 7 days against a minimum target of 150 minutes. Add a 20-30 minute walk to close the gap."
                .formatted(minutes)
                : "Dalam 7 hari terakhir kamu aktif %d menit dari target minimal 150 menit. Tambahkan jalan santai 20-30 menit untuk menutup jarak."
                .formatted(minutes);
    }

    public String activityMinutesEvidence(String locale, int minutes) {
        return "en".equals(locale)
                ? "7-day activity: %d minutes".formatted(minutes)
                : "Aktivitas 7 hari: %d menit".formatted(minutes);
    }

    public String sessionsEvidence(String locale, int sessions) {
        return "en".equals(locale)
                ? "Activity sessions: %d".formatted(sessions)
                : "Sesi aktivitas: %d".formatted(sessions);
    }

    public String generalRecommendation(String locale) {
        return t(
                locale,
                "Rekomendasi umum: minimal 150 menit aktivitas sedang per minggu",
                "General recommendation: at least 150 minutes of moderate activity per week");
    }

    public String moveMoreActionOne(String locale) {
        return t(
                locale,
                "Jadwalkan 3 sesi jalan cepat 30 menit",
                "Schedule 3 brisk-walk sessions of 30 minutes");
    }

    public String moveMoreActionTwo(String locale) {
        return t(
                locale,
                "Catat setiap aktivitas agar progres terlihat",
                "Log each activity so progress stays visible");
    }

    public String onTrackTitle(String locale) {
        return t(locale, "Aktivitas mingguanmu terjaga", "Your weekly activity is on track");
    }

    public String onTrackSummary(String locale, int minutes, int sessions) {
        return "en".equals(locale)
                ? "You have been active for %d minutes in the last 7 days across %d sessions. Keep this rhythm."
                .formatted(minutes, sessions)
                : "Kamu sudah aktif %d menit dalam 7 hari terakhir dengan %d sesi. Pertahankan ritme ini."
                .formatted(minutes, sessions);
    }

    public String caloriesEvidence(String locale, double calories) {
        return "en".equals(locale)
                ? "Calories burned: %.0f kcal".formatted(calories)
                : "Kalori terbakar: %.0f kcal".formatted(calories);
    }

    public String onTrackAction(String locale) {
        return t(
                locale,
                "Mix latihan kardio dan kekuatan agar lebih seimbang",
                "Mix cardio and strength training for better balance");
    }

    public String tryWorkoutTitle(String locale) {
        return t(locale, "Belum ada sesi workout tercatat", "No workout sessions yet");
    }

    public String tryWorkoutSummary(String locale) {
        return t(
                locale,
                "Coba satu sesi workout ringan minggu ini supaya program latihan bisa menyesuaikan kemampuanmu.",
                "Try one light workout session this week so the training program can adapt to your ability.");
    }

    public String workoutZeroEvidence(String locale) {
        return t(locale, "Sesi workout 7 hari: 0", "Workout sessions in 7 days: 0");
    }

    public String tryWorkoutActionOne(String locale) {
        return t(
                locale,
                "Buka tab Workout dan pilih program pemula",
                "Open the Workout tab and pick a beginner program");
    }

    public String tryWorkoutActionTwo(String locale) {
        return t(
                locale,
                "Mulai 15-20 menit, utamakan konsistensi",
                "Start with 15-20 minutes and prioritize consistency");
    }

    public String streakTitle(String locale) {
        return t(locale, "Konsistensi workout bagus", "Good workout consistency");
    }

    public String streakSummary(String locale, int workouts) {
        return "en".equals(locale)
                ? "You completed %d workout sessions in the last 7 days. Nice work, keep going."
                .formatted(workouts)
                : "Kamu menyelesaikan %d sesi workout dalam 7 hari terakhir. Bagus, lanjutkan."
                .formatted(workouts);
    }

    public String workoutCountEvidence(String locale, int workouts) {
        return "en".equals(locale)
                ? "Workout sessions in 7 days: %d".formatted(workouts)
                : "Sesi workout 7 hari: %d".formatted(workouts);
    }

    public String streakAction(String locale) {
        return t(locale, "Pastikan hari istirahat cukup", "Make sure rest days are sufficient");
    }

    public String heartRateTitle(String locale) {
        return t(locale, "Rata-rata detak jantung tinggi", "High average heart rate");
    }

    public String heartRateSummary(String locale, double average) {
        return "en".equals(locale)
                ? "Your average heart rate over the last 7 days is %.0f bpm. Rest well and measure while calm."
                .formatted(average)
                : "Rata-rata detak jantung 7 hari terakhir %.0f bpm. Istirahat cukup dan ukur saat tenang."
                .formatted(average);
    }

    public String heartRateEvidence(String locale, double average) {
        return "en".equals(locale)
                ? "Average heart rate: %.0f bpm".formatted(average)
                : "Rata-rata heart rate: %.0f bpm".formatted(average);
    }

    public String heartRateActionOne(String locale) {
        return t(locale, "Ukur ulang saat duduk tenang", "Measure again while sitting calmly");
    }

    public String heartRateActionTwo(String locale) {
        return t(
                locale,
                "Konsultasi tenaga kesehatan bila berlanjut",
                "Consult a healthcare professional if it continues");
    }

    public String comeBackTitle(String locale) {
        return t(locale, "Sudah beberapa hari tanpa aktivitas", "A few days without activity");
    }

    public String comeBackSummary(String locale, long idleHours) {
        return "en".equals(locale)
                ? "Your last activity was %d hours ago. Start again with a short session so the habit does not fade."
                .formatted(idleHours)
                : "Aktivitas terakhir tercatat %d jam lalu. Mulai lagi dengan sesi singkat agar kebiasaan tidak hilang."
                .formatted(idleHours);
    }

    public String lastActivityEvidence(String locale, String lastActivity) {
        return "en".equals(locale)
                ? "Last activity: " + lastActivity
                : "Aktivitas terakhir: " + lastActivity;
    }

    public String comeBackAction(String locale) {
        return t(locale, "Lakukan jalan santai 15 menit hari ini", "Take a 15-minute walk today");
    }

    public String number(double value) {
        return String.format(Locale.ROOT, "%.0f", value);
    }
}
