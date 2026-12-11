Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A53A606A68A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W+18Er1X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA2BA10E938;
	Fri, 11 Dec 2026 09:57:46 +0000 (UTC)
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 351E31132DA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:57:41 +0000 (UTC)
Received: by mail-oa1-f70.google.com with SMTP id
 586e51a60fabf-492f39f29c4so666234fac.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796983060; x=1797587860;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
 b=W+18Er1XTdXodh+or5yOQZrdngm8m9sSJ/UnzEYNcnaZsZnuBSNDDHztBA8KZvh6Cs
 UlNflgzanqVk1Kyrx8qyWANWSKXZ1yIRAmMssSE375G5b4FTJwqPvMuR/GRV2nnbkH+O
 QGT2F8ProApDkDXBeA2s3B73gJRSFJcvtcVWK4jg7M8dpWwYbqKynyJXqxgqxs7WVRL9
 VYKnfq1yec8/bCassWXJaMF4jm+bbZMzxEVZwhKmvNZRmAAr25GB8wH7955Qw5qlTWFV
 SWV0HdwNNN00KSc91j8GA0b4OmEgVl3eeuZEq/dbCh/DDOglWTXwjMVWJ2AzyVYKmbPM
 i70g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983060; x=1797587860;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
 b=azuqGjGLcISWXRiiCEd6yy9tDE1Ne0Mf6ih/qOyZGDB46LkPFZbp77EnRhg0hXzMx7
 k6h6gK7pm+ZhQgJlxqs/UKiaIGIWeTUFNb70MHAQN44KZNDym1an98DNpBSTlMXBXp/S
 TlBm7dzFlKV+7OAg5+LB6HaLEFUZVE6jdb6N2k6QKsOU0FZbm02vM4U5j5C3dC4m4ebw
 rxGhKVxx4CTovTiJC0GVlttdym+omkOrZP9nOn9OXh3W9odmVaw2HXh0jDwwHHsURBdd
 K6h+3rK6yx6TePqN1sUnocZeFUMImUY5YaQmiRmQ3ro6Q1uR7zRxGlbdx/5t75j/qAT9
 qy+w==
X-Forwarded-Encrypted: i=1;
 AL+hErFHNcLXaSpmSIJ7Nm3t+RdVP6UO5ag7hubWoTaaS48E2TxObhWLYIXXOuKYBiBBMT5bf/mki/8YW1A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEe0/bULyBHtOa/HMqXOAKVV8rDw0OHliOV7n8WSaffuu8lx8IJ
 F+saWspwb35GiPaf2JS3R8UhbegyTBpvtRRC9FVr8ETfK1aw6aEbGuZ0wDsSYLI/0xhewBjSGs9
 T5SpCZRwigg==
X-Received: from jabhr20.prod.google.com
 ([2002:a05:6638:7014:b0:624:4c19:b701])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:538f:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57fc6135cd5mr2361142b6e.27.1796983059912; Fri, 11
 Dec 2026 01:57:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:57:33 +0800
In-Reply-To: <sashiko-outbox-260295@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
 <20261210054845.1646409-2-yidilin@google.com>
 <sashiko-outbox-260295@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211095733.2629239-1-yidilin@google.com>
Subject: Re: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: sashiko-bot@kernel.org
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, 
 CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Fei Shao <fshao@chromium.org>, 
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Now that I2C_DEFER replies complete instead of timing out, does
> mtk_dp_aux_transfer() turn DP_AUX_I2C_WRITE_STATUS_UPDATE retries back
> into duplicate I2C writes?

Yes, but this is an existing limitation of mtk_dp_aux_transfer(). It has
always cleared DP_AUX_I2C_WRITE_STATUS_UPDATE, so the retry is sent as a
normal I2C write with the full payload. Before this patch, the driver
never saw the I2C_DEFER reply to a write, because that reply only
raises the EDID receive-complete status. The transfer failed with
-ETIMEDOUT instead.

Sending the write status update request correctly depends on how the
controller encodes it. I've asked MediaTek to fix this in a separate
patch, so it stays out of this series.
