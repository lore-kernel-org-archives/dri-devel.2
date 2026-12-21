Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0719606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ULpdArxu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BE7410E049;
	Mon, 21 Dec 2026 07:42:05 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9595410E388
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:41:57 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so4139495ad.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797838917; x=1798443717; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VJ3XG8uYv7cKJf9YwyKDvi5wFCrfciav9TkOhCacViA=;
 b=ULpdArxulo3rSfRcSfaWu8J50NAoXbU61iYD+xPCX4gOupfxNrmFeZZxWRzAH+5IL4
 kgcmncAaWQvZlmtzALyWkBCs8D1+prrQuATVLnVkE3STo4mnXjhJ5vaKhGuaVoLtx0jd
 lp+K1lGk7jh/TtEVliyNQJJV8icSZ9Mt0IC0Y0t2Mz6NISO1Ox9mlO14FB2LzaWGo21i
 cSBPZdy7UpzIxfUfwu0bfkuVOAYtMXR9dZM+WyT4olmf5D7Z7h3nESlT5ViLnrMABu/2
 3y60h4Sj6QRVU8pOYKOtVCwLxodASfQEvfExvh9Ei4qkjaQJGB0ms2dlLoz1c71SKs2q
 yyOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797838917; x=1798443717;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VJ3XG8uYv7cKJf9YwyKDvi5wFCrfciav9TkOhCacViA=;
 b=MZg7Wgb9VIJZhWzPyBwC8XpFJczAlTehy5JUn8Sl4XwBSlfjZcFVF0SGTKq+wNlw3i
 czXYUSEs9dMrYCYg5v4p9FExzw5TXS4hNWtT/qzfjeshJeA5xTBe0JR5AhuSWPnIxwJA
 cHr3cgIOT2YSrVTwu4J6OzQY6gRtAQHCotwBtGp8y4Lvuxw3aGwaVkxzSSafxU7Jhok2
 +gFvrvsbIt9DvDbLgCZxG2xG4iocvkhoFXfvWRJpsA1w90F/Z/cImBiwxcr8vXtLgdCZ
 aNk+cAX15fx6s5vBgjbf8VewJIn1ua44MbPoPCHcVNcL1lO+g4fkvRSQ8kq7DNa7AAB4
 Elzw==
X-Forwarded-Encrypted: i=1;
 AL+hErEPxoOSS8jvDdhA1KG91RLV2jwvpZvdMvyF9fgqHxZ2P/gQl+lCxXQDKGtSTzhJRTUgFeTQZ0IuNVU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhbCfh2ShEbovK8cRIpTYqSi3M/2Xmt0TJDSmQfL7Y/wwxtx+V
 ubpZmP17kQWLKlgo7G/1LSaPdbGsJJJLChtD9ZLwJ9AAZ8VNb8OEkuDhj0+NXF3dhSk=
X-Gm-Gg: AZFdTZcg7HyfY98VuLLnvhXxdxTx+aR6LseKcsXM+zviqwv5uQdB+Nw7zgS1V8Kctvy
 choF/yhmB/BlNhMrFHJuWyq3UjMXFPJEIdIKT8CzVH78BKaMie4Pb8Ck8z6SkxekeKlH2mAjqzU
 cf0jySkRoOuESzoG/eq1qci+qNVoTSg6wAT8+yteqYE+MNZOVw0bZm5erH0xUuaMfvz2C5OnR5w
 51GQ5DjmS+4iXfJ7NeNLavIBbXsk11I4KKCtbtESU2K175pBkswm2rhYhSrrg4aOEOHPiPw66AT
 pIEAkMTzRtdv8Tv27D7m2ke1EEW3vnyqibvpSNi+KkLRNydAWGvWCbuR6eZm9dCp0uITIsDkPuK
 P8U6zU3RY2mXjvaddesoliLAXe+K4lYJ5uv4R32H2HagIfpkidhbe80zHYG09dDjYHuXKimub7F
 xEHxJD7JIZVGM3ccJ0JntUT2pBjnwiEU7/DTQRU7fPuYEohwhpp9hXHe4oD4g5V7lZ+fmSEA0Qm
 t+dLj0dcfNCH/H21GaP6k4JZTanEth6Kycb1WNtCGGJJX7GlETqaD3upNn5AksZYkoS88KENYyx
 2yV+MwPM5p/zCQIVZUSt6WCsxzlIFgenozOPFVojJ8Qh6cDSZ6h8CltoOsCLcpz7sNIC6UR9KBu
 SRosruEA4
X-Received: by 2002:a17:902:f64b:b0:2f7:12e6:2dc1 with SMTP id
 d9443c01a7336-2f712e62fa2mr30534425ad.41.1797838917124; 
 Sun, 20 Dec 2026 23:41:57 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a51b5f8sm39055435ad.65.2026.12.20.23.41.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:41:56 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v8 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 15:41:50 +0800
Message-Id: <20261221074150.2303376-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281070@kernel.org>
References: <58a3072b3ff53123ea2553db8b4df236075c8f92.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281070@kernel.org>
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

Thanks for the review of v8 2/2. Responses per finding:

1. [Medium] !old_crtc_state->inherited skips VRR anchor on resume:
   Fixed. The check is now !(old_crtc_state->inherited &&
   old_crtc_state->hw.enable): a state inherited from the BIOS on an
   enabled pipe is still not anchored (the firmware clock family is kept
   for the initial fastset based commits), while an inherited but
   disabled state, e.g. after suspend/resume where
   intel_modeset_readout_hw_state() marks the disabled CRTCs inherited,
   is anchored since there is no firmware clock family to preserve.

2. [Medium] VRR anchor accepts joiner modes that disable VRR/LRR:
   Acknowledged, no code change. Same rationale as the previous round:
   whether a mode ends up on the joiner path is decided in
   intel_dp_compute_link_config() based on link bandwidth and pipe
   availability and is not knowable at fixed mode selection time, and
   connector->mode_valid() is the only validation available there. If the
   anchor requires joiner, VRR/LRR is disabled for that configuration
   exactly as it would be for a user-requested mode with the same
   timings, and intel_atomic_check_joiner() fails the commit when the
   adjacent CRTC is already enabled, as it would for a user-requested
   mode too. A full fix belongs in the eDP mode_valid/compute path, not
   in the anchor selection.

3. [Medium] no fallback if VRR anchor fails intel_dp_compute_config():
   Acknowledged, no code change. Same rationale as the previous rounds:
   the dynamic limits (compressed link bandwidth for DSC, HDR 30 bpp,
   bw_constrained retries, watermarks, CDCLK/DBUF) are not available at
   fixed mode selection time, and reproducing intel_dp_compute_config()
   feasibility there would be fragile. If the anchor is rejected by the
   compute path, the commit fails the same way a user-requested modeset
   at those timings would, and the next atomic attempt re-runs the anchor
   selection. If this turns out to be a practical problem on the quirked
   panels, a bw_constrained style fallback in the compute path can be
   added on top.

4. [Low] shadowed old_crtc_state and dead !fixed_mode check:
   Fixed. The inner declaration was removed, the !allow_modeset path now
   uses the outer old_crtc_state fetched at the top of
   intel_panel_compute_config_vrr(), and the redundant && !fixed_mode
   check was dropped.

5. [Low] unused linux/overflow.h include:
   Fixed. Replaced with <linux/math64.h> for mul_u32_u32().

Updated patches follow.

Best regards,
Jianeng Ceng
