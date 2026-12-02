Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC19D606A68F
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inW2P8I0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32B3F1121F8;
	Wed,  2 Dec 2026 13:49:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B05021121FB
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:49:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CF47612B6;
 Wed,  2 Dec 2026 13:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37B01F000C1;
 Wed,  2 Dec 2026 13:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796219341;
 bh=2Cyp72EqaArE9c6rfHp3RIssFAxlw8UcuVnwxSbcjkE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=inW2P8I0GopxZxkZTPwh/uOC9BH4Uj2JUplm21BIHuavaxo84KGPSHH6ORWNL5+7k
 ZalMR5RuPMkHE8R5xfUlIfB6v+6wX9b/7hNGqMwzH9JFfdO/zJrLv37kIAYgQqV/kQ
 VSCJGsQIYOa6Qddyb9J+YRexWIKPWnX15L2qdL3G5/SVx+lxdYOG2gxSM/TKnf2014
 03WB5uVe/71Dp14VMM4dQ3pKbxt7s83YA/LDTNcD9uXAsNG7ShEHv1ZcXKPWo12ZNo
 K+AHFyim4v6+JWnEfi9iktSkRMluPhO7IfpMUPcKsaaQ7i7paXGV9nD66WFijoGxt2
 yyx75YUIZ7DBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Andy Yan <andy.yan@rock-chips.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, Sandy Huang <hjc@rock-chips.com>,
 Maxime Ripard <mripard@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove
 now-redundant call to drm_connector_attach_encoder()"
Date: Wed,  2 Dec 2026 08:48:21 -0500
Message-ID: <2026-12-01-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129232003.1013697-1-samuel@sholland.org>
References: <20261129232003.1013697-1-samuel@sholland.org>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> As a result, in v6.18.65, the connector is never
> attached and HDMI output on RK3588 is broken.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
