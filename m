Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F14606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H+dTMfRO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E088710E07A;
	Mon, 21 Dec 2026 05:27:51 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BBA410E07A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:27:45 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f71743cfafso4680115ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797830865; x=1798435665; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UWbvkuF7iQIKi6N0bO8zD2ds2TukNMV3hb274mrru0c=;
 b=H+dTMfROr7zElqQoqR+1ciLp2aABQh2DWlBsi8Q2ZLPQJu1SaIp1i+0ak+BFD8cclJ
 As91jVjBeae6E6phf94BEKJfcJTvNUD8BT3+llo1eQJE3RGGfy3qUngVglu8dBxZt86J
 oSUNhSSp6wGpDlVEAYUwFpxRgWwrN6ht3c7RkoSkrjZZBz4XC8v+/MKiZ+rc0yczbKOS
 uoVwwyJMLKtKz+N5D3YQFlTMfZ7V3CyVQEHAI7nhgLz9utKsCWKBAPDuVb2ue4nHsxUq
 pZNYklORtj4eUWklgdMwMkEghRKsuNVYl1PTdieHlM0rRWlLORzWtL7aZWh+6xXD9oUu
 q9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797830865; x=1798435665;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UWbvkuF7iQIKi6N0bO8zD2ds2TukNMV3hb274mrru0c=;
 b=vPiiimvtilheaKaApR2dF5SS3VbFgEFz/Ci72dX8FrBO3XRgvtMXq4mVdzYORv4ptF
 SfdMQ67yQmmEbSZh6ZTrNUYj4RGUiY+KiCQ8NZVBg6iBSU+vh+uwq3WoTp/IzwvGBWsn
 4BR6Z5Qg6dUEPSamhqyXD4V/l1zFoaa3JUyUgjh6qRgKpJwgrnPjD9nAkmPFpmmoX6QF
 0QH50EbeKHooAZ5e46Jr+oIkWqo6C4CByUG6lunVUcQqEOHRaszUAVmKBLdkrFwCTAGS
 OHeqajhJpZKC/+8vix6AEtvKkMjr+Ysfp/Rv3b+fn6gnA08XPJ4HYIdh4IvDDhjI1n4I
 KtzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWr9boIqWqRAZ85sZouuZIUIqJnz64Hcu3ZO4xkHYPZaxfJSuRYbgHXbfPwNKHUeLx6CkbMukXoOk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXQxnN9i4SclP+nBPp1+b4mYtLahC6TUrV8Uct+6IbZY8AKZoF
 LSBEEdeBHKydM7B34K9pVdEBHEVJdqDT3/YOZXU251gfwod4gi+3rddtjhCnhmogvOY=
X-Gm-Gg: AZFdTZeI1dLnZKNCR1uKkowQRCGryYbgT+EdnOo63VMDjgyOwHkMtzqe/KjIgvJM7AI
 YL6dBr6eDGCpOIpef6UQ+VzewMGTO4Cb1LO1HPPAL6KzKznQDLGdwGtv9p6K+88pNn6edr5vJMY
 uU98BHQCKpvuBJLFhWrrHJ1tNnt6R9bcmiXlwoLJP80vFdN7SmpQ3tm3SWxmIsohWCghqSNXyJE
 CLIK4KOtn/7u6hiJOM2h2ZeEccHlN0VQthDN1y+pNvAhPxRZ8Mkkj1GEm7tjBxaN3yGlVLNF3jg
 xOls/kP6IHv6sSiNcStnchVtS8Go/GVfNPYksna34PqUymJsBhW8X0z1P4gfKBe86NH+BnvYPDx
 M0WJuq7D8HHNHe/9Z1fHLPov3aH6OSQ+euXL+j/YcW/8mTQTRv1xlpet+4iWikErnIW8xDTP+8g
 /omtL5pgNvZDRq7i5LVjwdCB9AkXuFacyz4xUmeil4emlN4eVDe4ITJa6K4ZlARsFlwcU4YJvDF
 9GxNdiC/hWJkDvPXpnxFa7LEwlc+kV6h2b4vDR2FkjW4Ka/aovtHNGWbOLqS9O3HSNqc/pZCfky
 J6erU6povNXDlXfsIh5Z1aGVbaI8HGjRmtrrPNdFvDUJPbBASPRizETD6hEr4/jGARlVqeSYAtT
 tImCTfSxaejGzbwdL8gCJ01PzLdIYaA==
X-Received: by 2002:a17:903:388d:b0:2ef:dc42:10a9 with SMTP id
 d9443c01a7336-2f58f9404camr44788975ad.7.1797830864755; 
 Sun, 20 Dec 2026 21:27:44 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f59f117a32sm28899935ad.33.2026.12.20.21.27.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:27:44 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v4 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 13:27:37 +0800
Message-Id: <20261221052737.1851474-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-268116@kernel.org>
References: <20261214081631.1543137-2-cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-268116@kernel.org>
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

Thanks for the review. v5 addresses these as follows:

- [Medium] DisplayID preferred override demotes high-vrefresh modes:
  Fixed. A preferred-flagged DisplayID mode now only overrides the
  earlier pick when it has the same resolution and a higher refresh
  rate (cross-multiplied comparison), so it can no longer demote a
  higher-vrefresh mode.

- [Medium] edid_prefer_displayid_mode() promotes arbitrary DisplayID
  mode: Fixed. The DisplayID mode must pass mode_is_valid_timing() and
  match the current preferred mode's resolution; only then can it be
  promoted, and only when its refresh rate is higher.

- [Medium] per-panel quirk mutates userspace preferred mode:
  Intentional. The quirk emulates a vendor EDID fix for a handful of
  specific panels (BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
  CSOT MNE007QB5-2, TMA TM140ADXY03) whose preferred timing is not the
  highest refresh rate one, where the wrong anchor makes every VRR
  switch a full modeset. The candidates are limited to the panel's own
  timing descriptors and are sanity checked; panels without the quirk
  are untouched.

- [Low] mode_vrefresh_gt() ignores interlace and scan timing factors:
  Fixed. It now matches drm_mode_vrefresh() semantics for interlace and
  doublescan, and compares with cross multiplication to avoid
  truncation.

- [Low] vrefresh fixup ignores non-sync mode flags compatibility:
  Fixed. Candidates now require identical mode flags to the preferred
  mode, so interlaced/doublescan/stereo variants of the same resolution
  are not promoted.

- [Low] mode_is_valid_timing() omits sync_start >= display checks:
  Fixed. mode_is_valid_timing() now validates the full
  display <= sync_start <= sync_end chain for both horizontal and
  vertical timings.

- [Low] edid_fixup_preferred_max_vrefresh() assumes first mode is
  preferred: Fixed. The fixup scans the mode list for the mode flagged
  DRM_MODE_TYPE_PREFERRED and bails out if none was marked by EDID
  parsing.

- [Low] public quirk entries placed in internal section:
  Fixed in v5, the entries are placed in the appropriate section of
  edid_quirk_list.

Testing: the series compiles cleanly and was verified on hardware; the
60Hz <-> 120Hz switch stays seamless in both directions on BOE
NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3, CSOT MNE007QB5-2 and
TMA TM140ADXY03, including after suspend/resume.

Jianeng Ceng
