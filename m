Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00919606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X3juYL1p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 586BD10E172;
	Mon, 21 Dec 2026 06:38:43 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADF7810E202
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:38:34 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f7309e15a4so4504105ad.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797835114; x=1798439914; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T+pY1mA1cFVQNOPdnQrGbHDMTNgC1DMWowVTr8xJEx8=;
 b=X3juYL1pUx6FgZty01JbcKdQ+f7kyNIVA6eqPUA+H3DtlH+ubYSMZeEcXuuXepb+dr
 871CM4/GajH6hGEqFEpB3HOUp9xAECqWNardxoagSeV0znK2jS6bt+DrzyxgB0OY8WLM
 xGVH7IqwN9tyMvLUXT31MWvJooCxw40JHUf0EoUl3q8pbXmrcYCjIHiZYURZFnG73U1W
 4K9Uqa0mzWpObEOhTDX7e/DtFo9G4GRxYBIRh17eLWs6ACaviuqdILhRsb7kGn6O4YLu
 UbHhwGg/rWFEPpCBRf3JRrrXnhtbUzvFbnzzK9bXlIH8i9T1zeW7MdoW/hMx3pBwZwWw
 HMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797835114; x=1798439914;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T+pY1mA1cFVQNOPdnQrGbHDMTNgC1DMWowVTr8xJEx8=;
 b=AiVJ7Wb6+BgbUSmZgau5GNXn6nfZPnJd52eO8hwMG9RFXNumxC8q9BJ2uXW5xcMmnR
 bMBjCmTq2RgQex0xhZQDbvLDf4Cgnl6mp46H9a1MiuRhvzMOsr42p410Es7kT1ofl9Ig
 NHvGD8y+Id70TXK6Elt/j7iqxelWlg6DMMioFGeuuh3AM4JbNLcemy2Oz7GnNTKApq+O
 EdUDGLHDwaS0g/NP+cuQ8IS9kSryXJO16mBDTkWgtx36v/XfegShW/Qb0or8QvKMtLSU
 lKOoqasgMtETn0b4fDvb3sLvT1LFTX49xTa3WYLdJPxTXAnEqa2KkiQsq7D9ugv3lgpy
 Ce6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEgU3ShAa4E73v7YJr5IiazbyITMnhaoQvAkPe6/63qk0L0TCISKFFwrfT9FQo9usIL/ctFTb1pE40=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEaH488AgM+tc+cqHj8BpUKUdWDIf8fbZ3XUgb+Pkc/ZMpM636m
 tOhRufVJiKh/sSYzd7D3ubcYUflrmlOoaXYWyYqT7EQ8fdUwZITNgjDbq0/FEjQ07WM=
X-Gm-Gg: AZFdTZc8iC3RPXsS+JmOsWuZEsW+GXpmAA4ppoUqGHqF0uXzd43hdkPy60bgCF+Iwsu
 cy5wRZCa6fKEn9XELlzVCdh2vodpkVpRCY02noaEXVXweVkz5ueTXHEaxRn5yTdtERh2S198Nj3
 JtuFy4cRaqZDX8FzPd2czrykBqmK36I4qT7tCpmOMqhD7l8/93simu64NFx5FRgjOlBUc+LJO3u
 0YNu+XjCe/kVtu8Qf3DqB48ZGr2YcykU6HuIAgtveu6CUODJXIJmK+wVo25ckufGxwzcTdA6h0P
 f/VYI9L3wy8FMOhPgeVx4J4y11TYXedKVrJWixYeJpDLsLl+z9Yi1h3g4qDExEHQ17mBaMPbsFY
 oA12qXAMHnEcL+7DG8eNitdCZ+yGvtlzqbDRwDL2rRQdVs+SIe91qdTeA/Kb0RgWzkoy+xE+mae
 BphO1e+ncXzaNMFJP1At6Qibjz6d5/FQqJzorQUcgg/pGxtLc+mSgeebOYbH5HTNpzJNGEcz1fv
 I5ElLdOz6iH7+/cijl9jIU31zJFcpbwygux3Q1eCorEPvDWQpgTPKXEETK21ucrKnAZY61EtSNT
 e6V67ztWpfkVGzAIqhJU6y3mAPMCCCM4pbE2pojYuGyzYtSnWWld8kSsPck8PjF22CohQvoEmM5
 ZmQ6xBLXB
X-Received: by 2002:a17:903:1a0b:b0:2f5:9f8e:73a2 with SMTP id
 d9443c01a7336-2f59f8e750amr42226365ad.9.1797835114218; 
 Sun, 20 Dec 2026 22:38:34 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a072dd7sm38255195ad.0.2026.12.20.22.38.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:38:33 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v6 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 14:38:26 +0800
Message-Id: <20261221063826.2090891-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281019@kernel.org>
References: <246787c22d95c32078e52030470a42b6bb826939.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281019@kernel.org>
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

1. [Medium] anchor selection lacks fallback for atomic_check limits:
   Acknowledged, no code change for now. The anchor is validated through
   the connector's helper_private->mode_valid(), the same path every
   user-requested mode of that timing takes; the dynamic limits
   (bw_constrained, max_link_bpp_x16, global watermarks, CDCLK/DBUF) are
   not available at fixed mode selection time, and reproducing
   intel_dp_compute_config() feasibility here would be fragile. If the
   anchor fails downstream, the commit fails the same way a
   user-requested modeset at that timing would, and the next atomic
   attempt re-runs the anchor selection. If this turns out to be a
   practical problem on the quirked panels, a bw_constrained style
   fallback in the compute path can be added on top.

2. [Medium] VRR anchor gated on EDID quirk breaks fastboot and power:
   Partially fixed. The anchoring now skips states inherited from the
   firmware (crtc_state->inherited), so booting from a 60 Hz BIOS/GOP
   state keeps the firmware clock family and the initial commits stay
   fastset based. On the power side and on the "compliant panels remain
   unfixed" point I kept the current design deliberately: the quirk is
   the opt-in that keeps the blast radius of the anchor behaviour
   limited to the panels known to need it. Userspace cannot reach a
   lower-dotclock mode with allow_modeset on the quirked panels anymore,
   that is the intended trade-off of anchoring; widening this to all
   VRR panels without an opt-in seemed riskier than leaving them
   unfixed. Happy to reconsider if the maintainers prefer a different
   gating.

3. [Medium] panel_anchor_fixed_mode() validates wrong fixed-mode clock:
   Fixed. A candidate for which intel_panel_fixed_mode(connector,
   candidate) does not return the candidate itself (integer vrefresh
   tie resolved to an earlier entry) is now skipped instead of trusting
   a mode_valid() verdict that was computed for a different timing.

4. [Medium] seamless VRR switch bypasses VRR_ANCHOR_VTOTAL_MAX check:
   Fixed. The stretch check moved into a panel_vrr_stretch_ok() helper
   which is now also applied to every candidate in
   intel_panel_fixed_mode_vrr(), covering both the vrr_ref_mode
   (seamless) path and the no-reference path. The vsync start check was
   tightened to require the stretched vsync start to stay inside the
   active area (>= vdisplay), not merely >= 1.

5. [Medium] 32-bit signed overflow in stretched VRR vtotal calculation:
   Fixed. The stretch vtotal is now computed with
   DIV_ROUND_CLOSEST_ULL(mul_u32_u32(clock, 1000), htotal * vrefresh),
   and the final stretch in intel_panel_compute_config_vrr() was
   switched to the same 64 bit arithmetic.

6. [Medium] fallback to intel_panel_fixed_mode_vrr_highest() bypasses
   checks: Fixed by removing intel_panel_fixed_mode_vrr_highest()
   entirely (see also 8). The fallback after a rejected anchor is the
   plain closest-vrefresh selection, which is subject to the same
   stretch checks as every other candidate.

7. [Medium] VRR anchor mode_valid() allows joiner modes that disable
   VRR/LRR: Acknowledged, no code change. Whether a mode ends up on the
   joiner path is decided in intel_dp_compute_link_config() based on
   link bandwidth and pipe availability, and is not knowable at fixed
   mode selection time. If the anchor requires joiner, VRR/LRR is
   disabled for that configuration exactly as it would be for a
   user-requested mode with the same timings, and the display still
   works; a full fix belongs in the eDP mode_valid/compute path, not in
   the anchor selection.

8. [Low] redundant intel_panel_fixed_mode_vrr_highest() anchor path:
   Fixed by removal. The anchor job is done solely by
   panel_anchor_fixed_mode() in intel_panel_compute_config_vrr();
   without a vrr_ref_mode the previous closest-vrefresh selection is
   restored, which also restores the 4a2bdf0c87c7 behaviour for the
   non-anchored cases.

Updated patches follow.

Best regards,
Jianeng Ceng
