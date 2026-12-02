Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B6C606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNuH8ECv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D21B1125E4;
	Wed,  2 Dec 2026 23:01:40 +0000 (UTC)
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com
 [74.125.227.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26A121125E4
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:01:33 +0000 (UTC)
Received: by mail-pj2-f10.google.com with SMTP id
 98e67ed59e1d1-3b3bbd46625so3885079a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796252492; x=1796857292; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
 b=PNuH8ECvugiS7wqNEPJTeicWTCXZxhtU23T/PBT6L87P9tATUsD2tY48SNi3EsE6x7
 Yx1qXV9Gla4cJLL2Z23jJmezEQnNvwgPzgvRlevjCEg8CBukexLRO/bT1sxEgOwNeeYQ
 +gBBBGrug6TvLY/0naPb5Dx678kvOIYVZ0DIXwoj71XWPq5rDRUjsK6sZTM9DNuuoJql
 uDQ3OWaXC/qLK6H5VmT195PP4TFupIT6gwIRKYeiHAD4xHHMuBGUZlMlQ87JY9i2syou
 KX5FcSJXeqA1hzhDIZSeAW5J2HF1/x2i8fQc+4CreqQ+wzUdVSXf/Wnct2C46rhk9Jg6
 lRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252492; x=1796857292;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
 b=KWHJGnV4w0xT/96Ma7NXpErHz+GnkJOe7WOIOrTzWLqOxoljD3KIrTsjwFvAOuAx4N
 BkLc3fIO9PbFJkJ2bWMHutkiFsqyOE5ql7qRfrRqucxvIOlJTl2s6Zo13h7GCtl5YqWH
 Kc0eB7tBoAuTbA7AYbwjBS5geNfVlLOVEoxB+OQ7UcRHcIT/GVIYOf3YL2Iel090X8is
 ogLmrrB7EbpvW8INBBOKe8PWwiUNmTPnwlQvmST431OjZyKomGfHCT8B/K0BaraO2og4
 kNDFNjGASvMZZtpxK3xfzK00OZkCvcrQnZpWjf5SgYwFJ5gRNuHibd0d2OPaiLu58UGR
 lZAw==
X-Gm-Message-State: APuU4Z8Qf33iMOkChKuzwwYkmDB02qGV2UN6kDcL6swpmjQUFBtpNVC8
 RkzyJ6z6pzsqwgbhTsm02X2i8WkggPt82oRCr0j1KENJcK/MRFNAcTFd
X-Gm-Gg: AZFdTZdQ6fz2GjM8JR2GMttahjVRzzIsLqPnytLavseui5EQExIs7sPRp51F8d0owNC
 gwbSYlDgnJO0VgcMtOijoBbXWbmcq+/SF+fcOuc7kr0LnGlB/lDzo91WDg1ThJ/QmqSbjMTmQSi
 73rR4rp/71xxK2xrH4IkNVAWA03MvMWQVYtVXVLRXQf18wcuje4mfsiSdQ5H+spEUEgNJVAq3Ok
 if62SqBpRZcwD0g71DRfgbJxx6Mg/ePXS5uVxJJLTlG5ZklpR8adFDoHeifRGJPgH+Qnn59pbXj
 Ck/cQrDD4Be+JqcIqpDmwV0JuMIxFrA0vNCXc5mthcQNDDc0saD60jw41xA7WZpbsMr5ECN9ui9
 RzmEogrMpH+xOAwTViY8s/Nn/fdrzx4kThviLj/9xMGwV9VaBoQa5toJjbrXZoEF+/Z311iUy5+
 NReREPebcw8NJ2ICxdRxXcEwM46Gyu3pTFxUod3RLXjRel11uKwjlEFYfwlkMwHqvHTYHW++akF
 jRY+Ob9AaNZpTbNuxwp8WHBZMF2OFxibLZ4XpCQEC2zqoxi0uo4kSRpIvq0rmFNNgMfwkVWsAhv
 JlwvH5NmcV7ndZH0dVoFbSS2gRIcRYe27QM=
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id
 98e67ed59e1d1-3b41c9bc501mr40098841a91.64.1796252492440; 
 Wed, 02 Dec 2026 15:01:32 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c79a37b1sm1192782a91.16.2026.12.02.15.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:01:31 -0800 (PST)
Date: Thu, 03 Dec 2026 07:01:27 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 11/16] drm/spacemit: add Innosilicon DP/eDP controller
 bridge driver
Message-ID: <57710dec-1ecf-4bb0-a2c0-b7a5488738bd@gmail.com>
In-Reply-To: <sashiko-outbox-239616@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-11-ce6cf7988202@gmail.com>
 <sashiko-outbox-239616@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 13:01:44 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Should spacemit_dp_link_priority_table[] also include
> {SPACEMIT_DP_LINK_RATE_5_40, SPACEMIT_DP_LANE_1}?

Will fix in v5: mode_valid() will take its limit from the table. I'd
rather not add a 1-lane HBR2 entry without a sink to test it.

[...]
> In addition, when dp->link.use_rate_select is true on eDP 1.4, neither
> spacemit_dp_bridge_atomic_check() nor the loop filter in
> spacemit_dp_bridge_atomic_enable() verifies that cfg->rate is listed in
> dp->link.sink_rates[].  If a panel lists 2.70 Gbps in
> DP_SUPPORTED_LINK_RATES without 1.62 Gbps, atomic_check() picks 1.62 Gbps
> and atomic_enable() power-cycles the link, programs the PLLs, powers on
> the PHY, and writes DP_EDP_CONFIGURATION_SET before
> spacemit_dp_link_train() rejects the rate with -EINVAL.

Won't fix for now: it costs one failed bring-up, only on a panel whose
rate table lacks 1.62 or 2.7 Gbit/s, and I have no such panel.

[...]
> [Severity: Medium]
> Does a single timed-out DPCD access stall for 6.5 seconds, and does
> spacemit_dp_link_train() double that stall by ignoring -ETIMEDOUT from
> drm_dp_link_power_up()?

Will fix the second part in v5: the training stops when the D0 request
times out. The AUX timeout itself stays.

[...]
> [Severity: Medium]
> Does !drm_dp_read_sink_count(&dp->aux) treat negative error returns as a
> connected sink?

Will fix in v5.

[...]
> Also, if spacemit_dp_hw_read_sink_caps() fails (or if
> spacemit_dp_bridge_atomic_enable() clears dp->link.max_rate and
> dp->link.max_num_lanes after sink_lost), dp->dpcd is zeroed while
> dp->connector_status is still latched to connector_status_connected.
> Later detect polls while HPD stays high see dp->connector_status ==
> connector_status_connected and never retry spacemit_dp_hw_read_sink_caps()
> even though dp->link.max_rate is 0.

Won't fix: the capabilities are read again at the next enable, where
they are needed.

[...]
> [Severity: Medium]
> Does returning MODE_OK when !max_link_rate || !max_lanes bypass the
> clk_round_rate(dp->pll_clk, ...) check, and does the else branch fall back
> to un-narrowed dp->dpcd values?

Will fix in v5.

[...]
> Also, when spacemit_dp_bridge_atomic_enable() zeroes dp->link.max_rate and
> dp->link.max_num_lanes after link narrowing is exhausted or the sink is
> lost, dp->dpcd is not cleared, so the else branch here reverts to the
> full un-narrowed capabilities from dp->dpcd.

Won't fix: it shows only after every training failed or the sink went
away, and the next enable reads the capabilities and narrows again.

[...]
> [Severity: Medium]
> Can spacemit_dp_bridge_atomic_check() and spacemit_dp_bridge_mode_valid()
> race with concurrent updates to dp->link and dp->dpcd because neither
> acquires dp->mode_lock?

Not a bug: the DRM core holds the encoder's bridge_chain_mutex across
these callbacks, and detect runs under connection_mutex. v5 takes
mode_lock in the two callbacks anyway.

[...]
> [Severity: High]
> Does pulsing DP_PHY_RESET in spacemit_dp_dev_init() wipe the PHY PREPLL
> registers while the clock framework still caches 148500000 Hz?

Not a bug: DP_PHY_RESET does not touch the pixel PLL registers. They
read the same before, during and after the pulse on the board.

[...]
> [Severity: Medium]
> Does registering dp->aux before spacemit_dp_dev_init() expose the AUX
> device and I2C adapter while the controller and MPLL are uninitialized or
> being reset without dp->aux.hw_mutex?

Will fix in v5.

[...]
> [Severity: Medium]
> Should spacemit_dp_bind() skip spacemit_dp_hw_detect_hpd() and the second
> spacemit_dp_dev_init() on eDP?

Won't fix: the second init is what brings the controller up again when
the DPU binds again without a new probe. It costs about 150 ms per
bind.

[...]
> [Severity: Medium]
> During driver unbind on eDP, does spacemit_dp_remove() ->
> spacemit_dp_unregister() tear down the component and PHY before devres
> depopulates the DP AUX bus?

Will fix in v5.

[...]
> Even without a racing deferred panel probe, spacemit_dp_hw_disable() exits
> the PHY and stops the MPLL AUX clock while the AUX child panel device is
> still bound.

Not a bug: the master unbind has disabled the panel by then.

[...]
> [Severity: High]
> Does clk_set_parent(dp->pxclk, dp->pll_clk) always fail with -EINVAL on
> K3?

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

[...]
> [Severity: Medium]
> Can calling spacemit_dp_hw_disable() in spacemit_dp_shutdown() run
> phy_exit() before the DPU master device shuts down its KMS pipeline?

Will fix in v5.

Cody
