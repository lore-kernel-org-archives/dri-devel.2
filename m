Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD01606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBmNZ+z9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55C4C10E106;
	Sat,  5 Dec 2026 16:01:57 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E06A010E106
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 16:01:50 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1225683f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 08:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796486509; x=1797091309; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CF4enEHAnkJKIBUxufaYC1nmjPVW+geokbSpm9LUiiw=;
 b=qBmNZ+z9Z0v08jBUKPKLukh1z2bT4SV/EsU3msUE/N7ezOBFLeYfcmNLqDVlImFeeb
 DnFZEm9VBqYD9U24frq6J3yHNtSP9d9kOundgC1pa/LVsZsZS0ExK5PjzWpSVuvgkKQ9
 Hcn62T5jW8MO9zRXQNY4FEi9vrkBmtU7LmzRTOmngFM7eJ8lTaDo4UzJrHvANyMp2h01
 FFHU6ZON2Yb5LD1qkOYDKZU1MKNU4yOATolPDhMtYG+6x0iemjo8fIackajqxtLjjVa/
 ISLUTVhbDvvJ1heODOXr2tKc5cZ/4APo7WXF/l9/crQDnbe/+q2yHdJgT97aqP5mH3hh
 6unw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796486509; x=1797091309;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CF4enEHAnkJKIBUxufaYC1nmjPVW+geokbSpm9LUiiw=;
 b=N7SBKi26Sx35LJEEeDlRlf1/rUg/bfVyovV0dbkd7Vrf+fdXs+bqfC69uPP/ed5K1C
 seCXQCCwYYxVdT+Pax0+FybPW+6eZdqB5W6dUXiu1wrtzcbrqvrDWFujgQnqTZdqclmY
 FAjTrJDB+wHXQk4TIZU1fGNaLeeEUUPNtACy3GYDE8gtXGtVC+NDHii4ue6waD8HvAyF
 vj4yW1DYNfj1OIdOmTn4m6wnigJsE9yZmoNPwWfxigpDlvFNO6RH/4VRlJAqwzWGZnKS
 EI+p1WHSCb2AtxzIeUKFHG1w+JOXUymmUR5BiveNSa8KhexPWD2zPv5W5AV+UPAtgWpS
 bOkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGCm1S6pL3X+fL2SUlNjK/OeZ3Zly/qCkq6mpzXMIIhIRbS/E9wbMm73N4c3EnvYbwohvZIHUdglf4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZW+1Qw8TBXFRMmrovuFpZ9xgJnQKHB7ZfJqgojdzri5hDHDqQ
 S5h/u/RYTZSezTrOkeDSeQ38VRp1nlBAgzSwM1eYq8ZxIKfL1PvyKaQ=
X-Gm-Gg: AZFdTZf5YyE/D84lIRxdhwleIgeqJPGd0PWWvYKYmYCYFTrNJ+m3r4DnI2KTrMkdllg
 cTPXLxddgezQDTRLJ0BiSJdIiqqwnue9S6M9+NapKXgEO0BXn0LgSAuGQ5o/EHwuAHNUrar6fa+
 5Xoqb8aP1HqYpXj3c1r+ZUfQNhOlhF5CxQ43OP0K9gFamEmVpIKo1h6VobtOcf8rRnxZfkd7P6s
 dgTthhlKFn8Ie0bTubar2vhMlOdfpjnkBjfrzpvzJDcrSHM0yNOpErV4GEVQkc8H92uj2BBLCZ5
 kC7B64D6LM/S/uX2BHGBzdPEY2RTuCbfJt6miFSE7bMExDCju2ugwGXqCrEOJiB5Et7WpJJ+2Nt
 Rx04b4YxNgb51upESzKx/aHfA0dPFTWk7l5X3xgWhcMbkj5ees6YPjNPJ+KHw6hygxqyw0h8GN1
 lDN3fJ4Itx/ACBuYMR0KtHrOH6/Td5uI86wYJZcBFu18lQq/M6v/42sKOTl3Ev6AZpJBcKYw242
 WFuvrM6ttmPydvG+rer3XTPpRc6/WGDh+3iGkCrkvYhi6YlfcnXkLr/VCu/eyTbNVZ3tu0rQhD/
 OCFn9razC2wJlj1/rmB+WhALN82Nv2Jcb2y4u5nCUYFsrA==
X-Received: by 2002:a05:6000:299c:10b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4d1e909af42mr7824546f8f.35.1796486508941; 
 Sat, 05 Dec 2026 08:01:48 -0800 (PST)
Received: from [192.168.1.67] ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2e8886eb1sm7811920f8f.1.2026.12.05.08.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 08:01:48 -0800 (PST)
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH v4 0/2] Make hang check aware of preemption
Date: Sat, 05 Dec 2026 17:01:45 +0100
Message-Id: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NywrCMBAF0F+RrI3MpK/Elf8hImmctkH7IJWql
 P67U0EUF8XNwB0u546ip+CpF9vVKAINvvdtwyFer4SrbFOS9CfOQoFKwCDKLhDV3ZVrR3uzgY5
 zy1XkzlLnJo8y0FQ4JxjgauHvL3x/4Fz5/tqGx2trwPn7FzugBGmyWKPRWcp3V9bWXzaurcXMD
 upNpQjKLFJKoswJIEkJC1CnXyr6UAjpIhUxpRNlXZEp3nXf1DRNT+L+z71aAQAA
X-Change-ID: 20250911-preemption_aware_hangcheck-8b9b3708efcc
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486507; l=2303;
 i=anna.maniscalco2000@gmail.com; s=20240815; h=from:subject:message-id;
 bh=Gke8mZfgde6UHR+gRcqbvzpfmeTogrkvwUKON/hIO6U=;
 b=GB5DMnbLYe92eAcIxZMTKNs60WMQZN1m7hgvTAbIdmPCCmUlKMKZyAtDScCOQAB7C8zZ3zBxI
 rpw5YAJPqxsCooyjrPsI7kkT+CgP6LQsQvGqPRKGeH2i4F2vmQ52/2J
X-Developer-Key: i=anna.maniscalco2000@gmail.com; a=ed25519;
 pk=0zicFb38tVla+iHRo4kWpOMsmtUrpGBEa7LkFF81lyY=
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

depends on https://lore.kernel.org/linux-arm-msm/20261102190010.720443-1-robin.clark@oss.qualcomm.com

Signed-off-by: Anna Maniscalco <anna.maniscalco2000@gmail.com>
---
Changes in v4:
- Move text from cover letter to commit message
- Address review feedback
- Link to v3: https://patch.msgid.link/20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com

Changes in v3:
- Addressed sashiko's feedback
- Rebased on reworked IFPC disable series
- Link to v2: https://patch.msgid.link/20261029-preemption_aware_hangcheck-v2-1-be0056e1f02d@gmail.com

Changes in v2:
- Various fixes
- Fix interaction with IFPC by using OOB vote
- Link to v1: https://lore.kernel.org/r/20250911-preemption_aware_hangcheck-v1-0-974819876819@gmail.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Sean Paul <sean@poorly.run>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Anna Maniscalco (2):
      drm/msm: Add an helper to trigger recovery
      drm/msm: preemption aware hangcheck

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 50 +++++++++++++++++++++------
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  1 +
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 32 +++++++++++++-----
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c   |  3 +-
 drivers/gpu/drm/msm/msm_gpu.c             | 56 ++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/msm_gpu.h             | 11 ++++++
 drivers/gpu/drm/msm/msm_ringbuffer.h      | 10 ++++++
 10 files changed, 136 insertions(+), 50 deletions(-)
---
base-commit: 446a86f7c96426b3f9f7d23d239c95cf9dd95ffe
change-id: 20250911-preemption_aware_hangcheck-8b9b3708efcc

Best regards,
--  
Anna Maniscalco <anna.maniscalco2000@gmail.com>

