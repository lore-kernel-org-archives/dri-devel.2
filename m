Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A670B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BWOEoX8h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E3AE10E1AB;
	Mon, 21 Dec 2026 07:41:55 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D57410E45E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:41:48 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so1587224a12.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797838908; x=1798443708; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DdAuhWu0wwZaaId5beLWtVbWmHiDVk3JVlP4MeK9NbA=;
 b=BWOEoX8hdo4m7Dy6HbCsk7aqfBFj4X1LY1Z13CtjRT+nNPQIcejuqiHR09UPSrgiuT
 Lxhi8GzLij2P7uZ5ANU+mpnXQJBIM88DzocejCgswTiEf7hEeIPD0QbYw5f0Pe2xzU8z
 5tG8/3yt9u7M5FwZ2j+p6bsWTsMAVgRKbjznA1fOCWpp09fCJ9v3Xp3WBY1tbtMCs8wJ
 FnJbjZabYc0AVKMoGtqTzVN3VE6Rfxiu6YCLiD7aA0LOJhqcgjyJ+VpjahRkHyJWz3q5
 NmOkvTz3HCCizJFBf6yHh2RdNQc/gbezPgyFc5HaUv1F0uMjVo0v3B6Nd8ypHP/SXAIl
 CfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797838908; x=1798443708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DdAuhWu0wwZaaId5beLWtVbWmHiDVk3JVlP4MeK9NbA=;
 b=j0E0f3maGY97y8SGRrB2ZMifSBjK+mmt2Mdqc8qvTfqUXH6u6HAH1eD28Ppzf7Y6hW
 CwQoJifRpN4yjqHM0JlNZPWi3w+9xF/AKxb3OVeTmEElFaTqhG6TXeXhk4AdXw9YXMhw
 pw745Ep3iF6GIN+PiVeKv/PXj48T6bjj7JTKrqemawnFbsflH2wmzsvOIgQuo1WzgXyu
 celBhrFNcGJRtk4iKmFNK7+I/KoR7UxNv8IvUYNLAcZS74uFPeCsWHKkZITUR+Fn+ZGG
 10Wl9P2JGjI4p9YrJv/q/r+9/ocU1XTimupWrKsIBpPdh3T2351tw3KHLLRDBk6/YOjv
 jYxA==
X-Forwarded-Encrypted: i=1;
 AL+hErH3QENDUhQxAxmbafKNGz6mJ2hN92l3yKs6D8kpfS1faFv2Aica0+5QmpL5eJJdmeXW03ux76qXZ7s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEi7gHoRv0g9hM8N3m4sRy4REipl6ixiF77/IwsCd6Hq0LxLmB0
 EC9HZglS4CuNRjvDvslH6GWEWOkY/MIpayL9BuafMXh0Hp9+rAi/TRI/GhrCiIWxqfQ=
X-Gm-Gg: AZFdTZd1MpIQ+QDVuHC2BPawKm0NHGB8mN/c7J6uZ9dmZ/y5lNNW/9FHJ7QXpNW2sNS
 UdMzsOLMQbTn4KE/kl2Mm7Bf1Z0walUU5ofP42+fs07YRRXVpINv9lhbfQ0MmLeAu7EGFfGI0Zo
 dYD0l/X66IW0l2VtLtTrCtL7OEL0lRYv4ANVFe5HuqL1CVisZ/wRJ1tRZDHCW8VlfE/1gH1iE0F
 C4vyI+lXNQuuDFVvC+M6eFoS7KLfVNdUY7DFnEnOOJNz2+MbJbLwD98szzZt6UjXdBuaqrzzlXq
 PWYqB1UisVadMKNctaVdEWKPmldiUpYMU9ugMZzfuv9pYE/HrXp5pv4CRv+i/NDdEp5NDocWWRZ
 fw3wVA6u8PjWINc/OtPDJAAdTMf4H8OcH2PrSydhWnSrrgwDDzFa61qCsn3BFEzncpevFN4fmbg
 czIf2WVSsC5oGzqCn8MIJ4bz1rjxgtpCC1mzIaKOVBiu4JZxwSmlMg1PbUYD2WZygbjF9IPn/uC
 PbOubvFta9zZdxJrOiW322CVkEfByMHP+G/0OPPRCwq3nH/iaRTsyoXIZO8qd2AErJIMZuxKvIU
 nzyh5gD76ia21F0lZDLeMECBir2vfnCRvtDczfqnNr6hXlnkvG5iNYg4VVAAUyYe9KTMV6rFfky
 t+7zKzRRD
X-Received: by 2002:a17:90b:1641:b0:3b9:59cf:170 with SMTP id
 98e67ed59e1d1-3b9b421bb65mr2985488a91.35.1797838908361; 
 Sun, 20 Dec 2026 23:41:48 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b43a6fsm10963757a91.12.2026.12.20.23.41.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:41:47 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v8 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 15:41:40 +0800
Message-Id: <20261221074140.2302825-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281087@kernel.org>
References: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281087@kernel.org>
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

Thanks for the review of v8 1/2. Responses per finding:

1. [Medium] rewriting DRM_MODE_TYPE_PREFERRED via EDID quirks conflates
   VRR policy:
   Acknowledged as a design trade-off, no code change. The goal of the
   quirk is not only the i915 VRR anchor: the panels expose a preferred
   timing that is not the highest refresh rate timing the panel supports,
   and userspace compositors pick the connector preferred mode for the
   default configuration, so the panel would stay at the low refresh rate
   for all userspace unless the userspace-visible preferred mode is
   fixed. The quirk is the opt-in that limits the blast radius to the
   five eDP panels known to need it, instead of changing the preferred
   mode selection for every panel. On the power concern: these are laptop
   panels where the higher refresh rate is the intended operating point.
   On the "no preferred mode after pruning" point: the promoted timing is
   one of the panel's own timing descriptors at the preferred
   resolution; if the link or dotclock cannot drive it, it also could not
   drive it when a user selects it explicitly, and the fixed mode
   selection (intel_panel_fixed_mode()) still provides a usable mode to
   the driver. Happy to move the selection driver-side instead if Ville
   prefers that, but the userspace-visible preferred mode is the part
   that fixes the default configuration, and that lives in drm_edid.c.

2. [Low] edid_fixup_preferred_max_vrefresh() replaces mode on vrefresh
   tie:
   Fixed. candidate is now initialized to preferred_mode, so the loop
   only replaces it when a mode has a strictly higher refresh rate; a
   tie keeps the panel's designated preferred timing.

3. [Low] edid_prefer_displayid_mode() ignores base_last_mode and
   duplicates:
   Partially addressed, no code change for the duplication. On the probe
   boundary: a mode only loses DRM_MODE_TYPE_PREFERRED through
   edid_prefer_displayid_mode() when a strictly higher refresh rate,
   valid, same-resolution mode exists, and newmode's preferred flag is
   cleared in every non-promoting path, so at most one preferred mode
   remains across re-probes. The whole-list flag clearing is deliberate:
   it maintains that single preferred mode invariant, which restricting
   it to the newly added range would break (an earlier probe's promoted
   mode would survive next to the new preferred mode after
   drm_connector_list_update() dedup). On the duplication:
   edid_prefer_displayid_mode() handles the per-mode DisplayID preferred
   flag while the modes are being added (the flag must be demoted before
   drm_mode_probed_add() ordering and later passes see it), whereas
   edid_fixup_preferred_max_vrefresh() runs as a post-pass over a range;
   consolidating them would move the DisplayID handling after the whole
   batch is added, which is a larger restructuring I kept out of this
   series. Happy to follow up with that consolidation separately if
   preferred.

4. [Low] second pass skips valid higher refresh rate base detailed
   timings when DisplayID sets the preferred mode:
   Fixed. edid_fixup_preferred_max_vrefresh() now returns whether a
   preferred mode was found in the scanned range, and the second pass
   starts from the first base block detailed timing instead of the first
   DisplayID mode when the base block had no preferred mode, so a valid
   higher refresh rate detailed timing added by add_detailed_modes() is
   still scanned and can be promoted.

Updated patches follow.

Best regards,
Jianeng Ceng
