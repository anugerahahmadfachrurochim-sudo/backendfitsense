---
layout: default
title: Backend API domains
---
# Backend API domains

API groups include profile, settings/content, goals, home/progress, nutrition, body metrics, health, symptoms, intelligence, workouts/sessions, activity, sleep, mindfulness, notifications, support, integrations and Wear OS linking. Use the source controller and contract fixtures to verify exact methods and payloads.

The request path validates caller identity, request fields, user ownership and domain constraints before parameterized SQL. Responses retain stable codes and localize display text by active locale. Mutations should use supported idempotency keys. Check the controller and API tests in this repository before changing a route.
