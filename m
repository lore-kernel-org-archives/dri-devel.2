Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911F0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ohVb+4oP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0627E10E37C;
	Mon, 21 Dec 2026 05:28:04 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62B5910E37C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:27:56 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce1b324c772so2053152a12.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797830876; x=1798435676; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kTmhEo5LV7SBRclMZnaJpS9DYB5sYwNc4Rmlz5/Gf0M=;
 b=ohVb+4oPekRBOHSTCSxxja6G2cYCYFb/+sHhrmILqh2e7/zDEc8rdypj1JfxcJO0Ru
 sGSQ/bdipgk3dQVDUpqzngJj2lKH+L9mQmAxaCnORBJQrsUR63MaNLPaw2bLsjqMs/H+
 IfS1TsxF2ono5gijtUxZ1QzC1MOlstDMEMoRY1xvHKXXF72sjmafg+uVUV9Lo283QrjP
 zcgvNTLDm+TNUKehmj7+Bqfp1akR1uF3VgOzUgSOjzuaj+yAHH9WkHbn8KqDpFQbTiht
 WruVpeTwGMeNWPC1qN+rm+p5R6vsJrULmTF36WRcoxMlBZhXkh4t0fNWybRwe4P4uQSx
 3ouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797830876; x=1798435676;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kTmhEo5LV7SBRclMZnaJpS9DYB5sYwNc4Rmlz5/Gf0M=;
 b=rxDL7mQ+ceU2SiptfdwZuBpZi+p4C7nIzuJT+MJ9Wu63YiJgtzT9zpsee8xDDsIaij
 sIhZP5U1n68Zc6WILZaKiSqYTXoBtVBVg5iHa5HF2GykkVNvu/h1feOSPRsf/ryV+PWw
 qVUpLPk37wnC47fUeSSsfZ2vYNhLNRBqmpJDjeh8E4HgLga1wbJz5rBOPUlPUX+7kSWi
 Wm9RITW4k2zEm+gjcWpMDzchk2KkVDhhtwkvIOUg8X1+Lmar6bOfU9xrKgipMbNbEhbz
 I1Q+ioPx+3UvVH0z9xTSXaQ1fD8r4ED1g2Py4PgPg3CTvaZ3i/hr+NuCU6VCr0TkwvUh
 0k/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFWZ9YtnuyVhTWjG4wbK5Tg0N1kzrDs8/Iuii6EY9xGyPFKnK0wbtEdbUjUgF9wDco1BVnMrE9GBLw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhXzsdSEU2ggcp9kZhQKdp6pgIjJv90IF5vzH0yxvMnv/RNRwP
 Roo6JwDMuHB4JU1Dth1k5YZbb2ua1Ms2f3Gi02RenKOojKEGgsPZYOkT06fpg6BhAVU26fTArTz
 6hc4ee6M=
X-Gm-Gg: AZFdTZelqK2Wi6+kdcv5vu0M/ehg1KwT44qY0/iB+tNeFJ1CQ3+N4c42IvtzRSoitDq
 xtWodg2t7YHzNlErXLFPySygQkUNZKIF7aVYScAQ6A3t7b7RbzzXileLhyHVh70rNfJHySKk6li
 gz/sdGI5Zy1tAuRpC5pcJ/gCzH1ptNx/Ge65f4tGmZEuEtA114vm85peWHJrAMfu2Glp2McfDxP
 aECTCd92bYprUOl3inMRXgm4PA1fBOeCZOP1pPQiSsB39PnBPJCrjtDqSilcXG/PQ+SgZ1oSM88
 tIdbUe6O+P9rkwD+98CdaYswd5TibINLsSUw4TIaLpBFqIB/RwpkYXSNVNhRSAMqzPWzkC3jUVz
 GJNzywg9avtoD/XBqQAXNHOBAZdfkXmu/6a+5t3k7sabJOWXC8ouavYMlf8aAooqb8wx7rUAAan
 1F21F1kwEc6Zhy+nF1tvNWRiXNbcNPqT3h7rxXrYNmkZWdJhw5BfMxxyJ3zWsWqkq3RTJPtOIjW
 tqhx+PWKLSeUPzZlYZQOoJl3rLaeHxRrFEyFkQToYbH2wClMmOESRlOOSaAf5z+n6iPyAVlgrM0
 7uHTrWwzkC2pRd85vr+3PwtCwAbc/t4KV3nADHYaPhd3ZJyID428d/o5OmeMCyrpXgVJo1pkF36
 ln9fnLnjP
X-Received: by 2002:a05:6a20:3ca3:b0:42d:a927:9df8 with SMTP id
 adf61e73a8af0-42da927a30dmr2983224637.49.1797830875877; 
 Sun, 20 Dec 2026 21:27:55 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a24bsm4655532a12.5.2026.12.20.21.27.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:27:55 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v4 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 13:27:49 +0800
Message-Id: <20261221052749.1852173-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-268130@kernel.org>
References: <20261214081631.1543137-3-cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-268130@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. All findings are addressed in v5:

- [High] intel_panel_fixed_mode_vrr_highest() drops vrefresh and VRR
  checks: Fixed. Candidates outside the VRR range or below the requested
  refresh rate are skipped, and an exact fractional-timing match
  (e.g. 59.94Hz) is returned as-is instead of being replaced.

- [High] intel_panel_compute_config_vrr() skips vrefresh range checks:
  Fixed. After the anchor pick, the code verifies that the requested
  refresh rate is inside the connector VRR range and that the anchor's
  refresh rate is not below it, and falls back to the previous behaviour
  otherwise.

- [Medium] intel_panel_fixed_mode_vrr() breaks scaled-mode VRR fastsets:
  Fixed. The resolution equality filter is dropped; the reference mode
  family check alone constrains the pick, and scaled modes keep their
  fastset behaviour.

- [Medium] panel_anchor_fixed_mode() bypasses allow_modeset VRR fastset
  check: Fixed. The anchor is only applied when
  state->base.allow_modeset is set; without a full modeset the request
  falls back to the non-anchor path.

- [Medium] panel_anchor_fixed_mode() bypasses DP link and clock checks:
  Fixed. The anchor mode must pass the connector's mode_valid() callback
  (helper_private->mode_valid), so a mode the link or the dotclock can
  not drive makes the anchor fail and the previous behaviour is used.

- [Medium] intel_panel_fixed_mode_vrr_highest() alters fractional
  timings: Fixed, as above; an exact vrefresh match returns the mode
  itself.

- [Low] tautological validation in panel_anchor_fixed_mode(): Fixed. The
  always-true intel_panel_mode_valid() remap and target_clock checks
  were removed; only the connector mode_valid() result is used.

- [Low] panel_has_mrr_fixed_modes() ignores refresh rate equality:
  Fixed. Modes with equal refresh rate are skipped, so two fixed modes
  at the same rate no longer qualify as an MRR family.

- [Low] duplicate intel_panel_fixed_mode() prototype in intel_panel.c:
  Fixed, the duplicate forward declaration was removed.

Testing: the series compiles cleanly and was verified on hardware; the
60Hz <-> 120Hz switch stays seamless in both directions on BOE
NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3, CSOT MNE007QB5-2 and
TMA TM140ADXY03, including after suspend/resume.

Jianeng Ceng
