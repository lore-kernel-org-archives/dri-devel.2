Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBC1606A6A4
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWDKL/KS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98C8F10FC82;
	Wed,  9 Dec 2026 09:36:37 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93B6A10FC82
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:36:28 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso379897a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 01:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796808988; x=1797413788; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U4/ZghlXJ6hF5rI9HwpTY6KS+hFHQPTZYLLpEzZxv1Y=;
 b=TWDKL/KSfg5Ip2elkjP44DmDTmU/DpLRJqYzAXr5dFvDnwpbjE6SIiVjj2lKAr1fTb
 GTPAZtk+2ROFYjlwukiJt0RnHri1PDITd6DQrV53DjL33rxqz0LwokzOaMchrABFGEIt
 //jKwSFXk2Vf5oEGwbpqisEeKvrfb3OlU1V5ZCdlRa4qXuQ5oqcaa4M4u6E2dCplzO4u
 zyMjSslYAWub4ZZaoe7/iNdJ/lwkOGPJVMn+2s7BT+N9E3S7Plh7X8DdvAuAKUSwzNWT
 nAQ7JsH/fAVGZdMrVDpuq10oYaOwdqh/egZtvqsBzMHw4OKPWNVfVxlYXqo8YneD4GfS
 UGNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808988; x=1797413788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U4/ZghlXJ6hF5rI9HwpTY6KS+hFHQPTZYLLpEzZxv1Y=;
 b=GtlqD+VOJQEgf7Ht1Z9pryJNucOQThaQDZ2a3iNT0CaoFFBsH4WvCV52SlVUVd6BWC
 rcHHKUx45a5MPCOo0iLpIOdcPvrdUVMPAQzJFOhZvEoq140E1H0WltEgG65Mk0nC50ZQ
 Pot3by4WvR6Kj932p8utxxvtvDQKWNqqSfySGIgVK+eBFkoX6eo7eXwSEHEL0QwclhcE
 NsYToRGjtvjLVVT7zDadMCQdgjwbcpYZGC8T2JkRT6Ijs+oIEF2j1ISXum32yC1+KVgP
 wCnmdbdyKGH0WnlL1qHAezpr/Vlev9UfCrRmGhavU8SRCKMUYkkc+/vtWpb2tRotgJHG
 WJAw==
X-Gm-Message-State: AB4q+uH/ef5hpbeAxpaY5feVJY11qmIm6XKyQz3/32DrESQ+OUjDyhLT
 vADE4GuUOFERHi4T4WFTGfMXtD300gV9wCsQgI9RbrR30hyVdk4VdXO7Od2WU4ow2H44lqIewdE
 RH+Gp+RY=
X-Gm-Gg: AZFdTZdNRiB5DlZoID7UZfnJ4eVhdMNVgCvo4OxhzhHuBnb0QqGWqHT6Fv/prAmCv7s
 6DOt+43zGz03EAskjHgtOknTQhK2FazYImeFD06hGsyQl4JJCU7OuPMl/AjudFobFUxMUEpOT6e
 NypnHtADTmusSRWh6iImg7IzUlT1NtAG/1c8n7KseKFdHowITL4gg49c36PudexyeQNtQsVf38B
 4hKo53R9pt/Xd9ZTP7S+RprbdsWeZKmnvDbrgZof7xhkvqGJEqoKcwf7u4Qg+yh+PJNM4WdbP6V
 LmpCyZ64+Ju9bN6xnFZJ5OGYzid/vlfn5qjxAgtn/Pc7y8yjg1EtGPpA9Kfe78iZpr7jgAdTWCd
 BUMi02l+PT7de/Aqqkz5n+Gn69exmCOD0BNzmuBmStQM9BpDEQhw3K4kXA/KkFWFpytfSXVyVJA
 4Wqw+keRqK8FtL95HMCOGVCe0ccce9/63j8cKlvv8C93m1ojuDz0C5EJV+Vhaun2n1sh0OwTcak
 71y0tIMXm+OOSjOurSndp1sRyjXyGb8rSVCZop3m6J303pBa8XNAZAnP+kb3mamgSUNfjcGAWik
 oikre9cp5Rc2w1X8mAi+vcbk8+GgHi1KjBFNLxDEtACxo2Guh82ekgOvM83FHSo=
X-Received: by 2002:a17:90b:4b8b:b0:3b5:29e:11b4 with SMTP id
 98e67ed59e1d1-3b86f33b648mr2598569a91.44.1796808987859; 
 Wed, 09 Dec 2026 01:36:27 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b881ff9fc8sm1593003a91.0.2026.12.09.01.36.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:36:27 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, dri-misc@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v3 0/2] drm/edid,
 drm/i915: anchor VRR on the highest vrefresh mode of an adaptive sync
 panel
Date: Wed,  9 Dec 2026 17:36:09 +0800
Message-Id: <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

Some eDP panels advertise the same native resolution at several refresh
rates and mark the lowest one as the preferred timing. The pipe then has
to be anchored on the low refresh rate clock family, and because VRR can
only stretch the vblank down, every seamless switch to the high refresh
rate becomes a full modeset with a link retrain, visible as a blink.

v3 splits the fix in two patches:

- drm/edid adds a quirk that promotes the highest refresh rate mode of
  the preferred mode's resolution to be the preferred mode, so the
  driver already gets a usable anchor from mode probing.

- drm/i915 anchors the pipe on the highest refresh rate fixed mode when
  the pipe is enabled, gated on the same quirk.

This replaces the single i915-only patch sent earlier. Compared to it:

- The anchor no longer changes intel_panel_fixed_mode_vrr() selection
  unconditionally when vrr_ref_mode is NULL. Closest-vrefresh selection,
  and with it the lower clock fixed modes for power saving, is kept on
  every other path. The anchor is applied at a single point, only when
  crtc_state->hw.enable is set, and only for quirked connectors that
  report at least two fixed modes of the same resolution inside the VRR
  range.

- The resolution comparison that made every panel fitter scaled mode
  fall through is gone. The anchor candidate is validated with
  intel_panel_mode_valid() and must still map to itself.

- DisplayID handling is added, since DisplayID can provide the preferred
  mode both before and after the base EDID block.

On the preferred mode being "removed": the fixup is scoped to the quirk
and only moves DRM_MODE_TYPE_PREFERRED between modes of the same
resolution, so the preferred mode concept is unchanged for every other
panel.

Fastboot: the refresh rate programmed by firmware could not be read back
on these panels. Entering from fastboot to the desktop does not produce a
blink, which is what the mismatched case looks like on these panels,
since every switch to the high refresh rate clock family becomes a full
modeset with a link retrain.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-1,
CSOT MNE007QB5-1 and TMA TM140ADXY02: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

cengjianeng (2):
  drm/edid: prefer the highest vrefresh native mode for adaptive sync
    panels
  drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

 drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_panel.c | 152 ++++++++++++++++++-
 include/drm/drm_edid.h                     |   8 +
 3 files changed, 323 insertions(+), 3 deletions(-)

-- 
2.34.1

