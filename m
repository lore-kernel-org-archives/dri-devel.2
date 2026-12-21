Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072CD606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VQCo46Pk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6186C10EB89;
	Mon, 21 Dec 2026 07:01:26 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BB6A10EBF4
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:01:17 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f596345d15so6688155ad.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797836476; x=1798441276; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VBOTWU7v66qeqMfTnPDZRIuyEWga8NWCX7E/EZtY97A=;
 b=VQCo46Pkar29JNrs2jIDUHmsAsqZ22nqIpEDatut3LRWoTeVkDPXrW8N8WmCggdimd
 7vKfpIorV9LBZIkbIco3AFQUzYdN/vK9EJxBQWmV/zbw/fo/kUdoaS3j9fHWrD59moSz
 kZ0XVbhrKCFu3C59VppF+0vy0B+3g6CSgSGU+qjwF1s0iCAeNPAZUia/v3OeC8UwplKe
 G4AGbjtXzCqsaWTzuN08hSt5c4GAzctNiVlq5p+WuGjOqZJvPYQJS0Z5WHkP21LyKy6h
 k2zar1ZZfEyAWkVd9e9tPTSS+X/rP8iSStqNB+GJQDlCMDRGNWwNsbX+uYwGsOLoF0lK
 C7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797836476; x=1798441276;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VBOTWU7v66qeqMfTnPDZRIuyEWga8NWCX7E/EZtY97A=;
 b=hWpe6ABMyty9BYnNCAC5JVcVdLum7IVNth2tUtDJDeN7fOlZCLrIg2y4dJ1SydX7X1
 dr3UiuQh/WONEw1LzPqB9cTqOX+pxYjHQhG3zCvCuQrRobOdaGj+wb1AifI/ZQ8wcnDJ
 sB8G0oGuXcLrj0LxgqO0PQrkEKCkzMwt42mdYP4FGBIQtO5gUOHS1gwSzYEj7hSWBF9r
 4iOt/1RMCUrb8DhYaQt26RlAG4wPp9B8zSH+VRDuMiNuYXJ0+GI+lYphbJF1hHUID7e4
 PfV7rOOE4vpUVxvtIsC3pTX1F7tZqOXMQoKtPK+IYyudgpdmApA1cvBhDR4EeHCaCVvB
 06+g==
X-Forwarded-Encrypted: i=1;
 AL+hErEUVjb0ApHdPgHVx6UPv0xl/vi+xlMm9sdIpIakwt30QC1a3IubMIsouF2fTeoUlo4iBB6zrkGSDs0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETBheXqbKhLoNQ5sUhi+estvY+Xbrd8kR5PuEBEMP0u5fHZWzY
 Sd/1sKA0OlDsPOiTMAC/dTVWMUYaWDGCHoERdpU72caImfwBCJCmNwX0nyc2sghul8c=
X-Gm-Gg: AZFdTZeIm13CypWak9aq9c6Ignb9ItQQ8STUnWixY5i8pU2sYnSR4mErl+sQaOceGpZ
 ZIaeM0T0G5oM4krGZnkT2alMAIE+6uRv4Y7lm02peqceyuUctvbuAachzxYyMMz30mZEB6SsaQe
 gGx52b6Bu40C1N4PABBtUNhQWhrpGrcBXnEoN30cWZaM49BpR3uWcd7aa5K/XSsimd6Nj+vh5UM
 vE9rbf0pj4Zsro0m5sKI0gdMFOWlW3HAfUpw3ETJs4NFDGlctp2v35p6gY5gWwuM+4xobJB3otk
 +YFqMI3Z60+d2nCfJxEjsvJn3cXVKIlFtEPa2OgxEfK4WD3gx781rJtObJYR/qEvxUlGcdrHc9G
 5W/Gad3M/B4R7tCaM+HY+boTkgUr0v39bujGF3StQbrrcTrN8jvSCSjva3+kEaDPu9HQut9SbBC
 rjDl60nML5P2jhfmeoQ86euCmMOcwk1EvOAqHSuZUpcaKtxECo7Ji47HKSxGiguH19jGBQYAIr3
 oBrr4W91f83dV+ER5+BpYe7FObYg1RFAeOZGmLFKODPxcEatzkSNTUMuzTMWPSgio0xE6bRmW0T
 nkKkUjEne2UojZSEHvzMBUs5K4E5LNoXnysASySAqBTltNu4g1qe56yfCpW2q12RNfEWNOR2JoH
 SJwP8Seyc
X-Received: by 2002:a17:902:e5c1:b0:2f7:2bd5:6df5 with SMTP id
 d9443c01a7336-2f72bd56f63mr21244725ad.47.1797836476265; 
 Sun, 20 Dec 2026 23:01:16 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm38033865ad.2.2026.12.20.23.01.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:01:15 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v7 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 15:01:10 +0800
Message-Id: <20261221070110.2167501-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281039@kernel.org>
References: <e3e7d6a3164f0c616ad42e983927eda923cde4f1.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281039@kernel.org>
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

Hi Sashiko,

Thanks for the review of v6 2/2. Responses per finding:

1. [Medium] checking new crtc_state->inherited breaks BIOS fastboot:
   Fixed. The anchor check now tests old_crtc_state->inherited instead of
   crtc_state->inherited, like the other fastboot checks. Since
   intel_atomic_check() clears inherited on the new state for every
   non-internal commit before the panel compute runs, the old check was
   always true on the first client commit after BIOS readout and forced a
   full modeset.

2. [Medium] mode_valid() anchor check ignores joiner, DSC, commit limits:
   Acknowledged, no code change for now. This overlaps with the earlier
   finding on atomic_check limits: the dynamic limits (joiner candidate
   pipe availability, compressed link bandwidth, bw_constrained,
   max_link_bpp_x16, global watermarks, CDCLK/DBUF) are not knowable at
   fixed mode selection time, and reproducing intel_dp_compute_config()
   feasibility in the anchor selection would be fragile. If the anchor
   fails downstream, the commit fails the same way a user-requested
   modeset at those timings would, and the next atomic attempt re-runs the
   anchor selection. If this turns out to be a practical problem on the
   quirked panels, a proper fix belongs in the eDP mode_valid/compute
   path rather than in the anchor selection, and can be added on top.

3. [Low] commit message contradicts anchor selection implementation:
   Fixed. The commit message no longer claims the anchor picks a mode of
   the requested mode's clock family or walks the fixed modes in
   descending vrefresh order; it now states that a full modeset with
   allow_modeset anchors on the highest refresh rate mode passing
   connector mode validation across all of panel.fixed_modes regardless
   of the requested mode, and that !allow_modeset commits and BIOS
   inherited states keep the seamless/closest-vrefresh behaviour.

4. [Low] panel_vrr_stretch_ok() comment contradicts vsync_start check:
   Fixed. The comment now says the stretched vsync start must stay at or
   after the start of vertical blanking (>= fixed_mode->vdisplay), which
   is what the vtotal >= vtotal - vsync_start + vdisplay check enforces.

Updated patches follow.

Best regards,
Jianeng Ceng
