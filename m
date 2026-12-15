Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA4B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO//5hrS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6921610FBAD;
	Tue, 15 Dec 2026 08:04:34 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25C3210FB64
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:31 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-53634b8328eso1168381cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298050; x=1797902850; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qMOCX+TuBvfV9brd+MPJ6urbX3B/4bVJP9qJkV5/x2s=;
 b=OO//5hrSJB+dYraDbygMIU575KXiiwdBIJl9gjPPThvqNT1rWJQqLMJAs/6c2TaRAl
 chRzxTceQB/HNiwda0mmB0ouRDT60tsb7Iwmv8+62yiRVIh/j6yIsyClMnzMvd8+cO5r
 CXtjHvjMeZbL05PBabWoRkdjXUKWEOQi19JmXTtEHbbkU7y1ssADlX4+lsIrs/nh+IFj
 FpSZ4VcG1Ok3oXHMvZeAnBL5Wold8q+gyYecQQgmzUXUXpDgszKwHNQjJDqTIDfJ3bON
 P5J6ysFsxfWopMh0T+QoxIR4E1V134Ew1r96HRekvPPJ/y1/IfI5iFELkgtK4NYJJVhd
 4umw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298050; x=1797902850;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qMOCX+TuBvfV9brd+MPJ6urbX3B/4bVJP9qJkV5/x2s=;
 b=A4bOp6A2IEUROZHVs7PSSGm3qXUQ1qb/7BQxwexrFFpT9zXonqG0Zc/NjIgwmQCfYc
 4vjXud8gQCKgKU2R+YFxpv0QoVpJ8lBx6Soqia/wzKCm9ZdJjCq8CHxlkQnTNKBy8ZpQ
 hmEgr40ZYmFa8bf1g7aK/Mhn/nNySpNiCdLuaEvckauU2g7sEJQKUUtujVBoBiv8Z4rh
 ux/pvERNSgEkZc54ZxIHB04DuwIQd4R/OfxmNk4ZUJIzgIWXWT/NkjbPmKByI0oHyeZF
 HSFtHdl7r1uVBlgjEoOyiVEJ8xGOumQIo8RlFNilmkAl8nnYifTobWEZhonymB/Ai4Y5
 ti0A==
X-Gm-Message-State: APuU4Z8niSXg2Mz17SRo4RDOnWMx4gS4gjJm+a50+fKlsfuj396NCG5K
 UrwXQr/p4KQT2G2OWmqjZXYWxAs8vvxO+CYYXJajHUPfpuHzUcEy5Dl3
X-Gm-Gg: AZFdTZdIQzHOcLe+CyDAmbshvOOdkiWNpj7ldM1RVloslDglSCdo2mM4xhdXUCuqpk4
 rJVO8nDhBYNsH8VfevcXFnpR37zx6C90Gjks23SVT79Q8PubRWvExZFpTnM9lgCtI2eNHEQ1w+R
 kub1JkDFax5LV9H0XP7a2K73iDiKEOAv/k4DO/ZdbRzzRmdSw9qY4pELXS4Qc80Vsj8xqMM4md6
 4gZJHYlygZkIburMXclPAbFv3aKD2VckCA6URjpyP3oLsuXYMQxGf2KS1XcgKbRZNPG3trs5fg7
 b317QjctWTRVbihfnPW3h+tg1Ylr71XphrQsqttumF/kTl3j/J33qjH/HCOgLLYHXF+8cc+RA5F
 NO0X1UPqe3UFnEfmd53jq1aUcQ802RHGtcIqCWdIZC9bCgDRJ8kJvAof6GdqBJxgh5DQb2w2y6S
 BPOCHWwt+R35uPLtnytgfllwBSpcv92CpbgJrh4miG6Pq6+D0+SFYznsDd4QhXGe2jCPW72+xH6
 9WGND7hLvF3314IhVwo/KK452KG7kgMeQ2zLnhE2+EBwD42km4puQO1tP00jixZ+M0BUg5Xsp78
 wpvPzA8KUk6s0Mgm0AStK1lMWPCItdlFf7c2rXuSfq898JbVozlRkABE5hCDCMnpNA/UrBJe53X
 Dbbq8UFudGXT6iJrNWCj6Kc+wqctmEJmPnB6ApOYsdIbVWVt9aRwCmImmJPOdfA==
X-Received: by 2002:a05:620a:4411:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-94c972998fdmr879872085a.77.1797298049807; 
 Mon, 14 Dec 2026 17:27:29 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad73065fsm55183485a.21.2026.12.14.17.27.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:27:29 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ville.syrjala@linux.intel.com, jani.nikula@linux.intel.com,
 chaitanya.kumar.borah@intel.com, ankit.k.nautiyal@intel.com
Subject: [PATCH 0/3] drm/i915/hdmi: Allow fastset for infoframe changes
Date: Mon, 14 Dec 2026 20:27:24 -0500
Message-ID: <20261215012727.785000-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:04:33 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On HDMI, any change in the GCP packet or the AVI, SPD or vendor
infoframe forces a full modeset. On some sinks, such as the HDMI LCD
controller board of the Alder Lake-N (N100) mini PC that I hit this
on, every full modeset blanks the picture for up to 2.6 s. Two cases
caused one:

- The first commit after boot. The firmware sends only the AVI
  infoframe (infoframes.enable 0x10), while i915 also sends GCP and SPD
  (0x31), and the AVI infoframes differ in scan mode, active aspect and
  RGB quantization range:

    firmware                              i915
    scan mode: No Data                    scan mode: Underscan
    active aspect: 14:9 Top               active aspect: Same as Picture
    quantization range: Default           quantization range: Full

- gamescope setting the "content type" connector property to "Game",
  which changes only the content type and IT content fields of AVI.

The full boot log (drm.debug=0xe, unpatched 7.3.8), EDID and VBT are in
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095

The transcoder can send new infoframes without a modeset, so this
series programs the change instead. Nothing is left unprogrammed, and
the post-commit state checker still compares all the infoframes with
the hardware.

On DDI platforms at 8 bpc, this also makes the first HDMI commit after
boot a fastset whenever the rest of the state matches, as it can already
be on DP. It used to be a full modeset almost always, since firmware
rarely sends the GCP and SPD that i915 does.

1: write the fastset infoframes in the vblank evasion critical section,
   next to intel_pipe_fastset(), rather than from update_pipe(), which
   runs outside it [1]. On its own, this moves the existing rewrite of
   the HDR infoframe.
2: AVI, SPD and vendor infoframes. This also makes fastsets of "content
   type", "aspect ratio", "Colorspace" and "Broadcast RGB" changes. The
   HDR infoframe is now only rewritten when its data changes, so a
   fastset that changes no infoframe doesn't touch the DIPs.
3: GCP, only at 8 bpc: VIDEO_DIP_CTL restricts turning the GCP DIP on
   and off with TRANS_DDI_FUNC_CTL enabled at other depths.

Tested on the Alder Lake-N (display 13, HDMI, 8 bpc) with this series
on drm-tip, with i915 and with xe (xe.force_probe=46d1):

- Boot: the first commit after boot, from the firmware's infoframes
  (0x10) to i915's (0x31), is a fastset.
- gamescope's first commit, which sets "content type" to "Game", is a
  fastset.
- Atomic commits without DRM_MODE_ATOMIC_ALLOW_MODESET that change only
  "content type" (Graphics, Game, Cinema), "aspect ratio" (16:9,
  Automatic), "Broadcast RGB" (Limited 16:235, Full, Automatic) or
  "Colorspace" (opRGB, BT2020_RGB, Default) succeed.
- The vendor infoframe turned on and off by such commits, after
  overriding the EDID with one that sets HDMI_Video_present and
  reprobing, then removing the override (infoframes.enable 0x31 -> 0x71
  -> 0x31).

No state checker mismatch or warning in any of them (drm.debug=0x04).
With CONFIG_DRM_I915_DEBUG_VBLANK_EVADE, the longest update under
vblank evasion was 16.8 us for the boot commit (GCP, AVI and SPD
written) and 9.3 us for the property commits, with either driver.
Without the series, the first two cases are full modesets.

Not tested: other bpc, other display versions (HSW-TGL, or Xe2+ where
some DIPs are double buffered in the transcoder clock domain), and a
CONFIG_PROVE_LOCKING kernel, where each MMIO access is slower.

This series was written with an AI coding assistant (Claude Code,
Claude Opus 5.5): the code, the commit messages and the test tools. I
reviewed it and tested it on my hardware as described above.

[1] https://lore.kernel.org/intel-gfx/awBw3DlWwFrl16Vw@intel.com/

Alexandre Bury (3):
  drm/i915/hdmi: Write the fastset infoframes under vblank evasion
  drm/i915/hdmi: Allow fastset for AVI, SPD and vendor infoframe changes
  drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc

 drivers/gpu/drm/i915/display/intel_ddi.c     |  11 --
 drivers/gpu/drm/i915/display/intel_display.c |  28 +++-
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 166 +++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_hdmi.h    |   7 +-
 4 files changed, 177 insertions(+), 35 deletions(-)


base-commit: 2adb902e67553993bad547b974bdb8c868554055
-- 
2.56.1

