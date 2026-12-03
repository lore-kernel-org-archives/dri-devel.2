Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC64A606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGLoD99r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AADC10E72F;
	Thu,  3 Dec 2026 13:48:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A32510E72F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:48:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 149CF41B1C;
 Thu,  3 Dec 2026 13:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D957F1F00896;
 Thu,  3 Dec 2026 13:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796305696;
 bh=ggGTWE2G/QEbvwWEBMuvxBxdbUhYTFAS2zFYnP2+JR8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=fGLoD99rZVW0z9hIafXbpsy2PefuaW3mROnhCJmXXYMyGDG7D/QbNHrTOuTq5RlvM
 P4fSoM49mdtKkGA8NrW0XcTn9LrFEs/MhLMNBHA0gcYM7HUAWS5o8PI6/cvR6tqe17
 OoE5Fytr7hU6w7cafBSgAm4VLWdJnJImF3Np4uVgj1kH+Z7t6Cv/I+1yDkykXG6vYG
 ObHDT5QTtL7JYuDbW1K3cCCLIn8bjOxtwY0DHaahDxQb7Ax2KCNoEH/7xXZIxNbVyb
 xDLbeAwFBAa2QfLh3UlqnNIDFeKIMy1Ms1tvqTzlsZiqgMqMDD2n7x2VL6/AmAUYCa
 V94yPo2hx1Vug==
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
Date: Thu,  3 Dec 2026 08:47:45 -0500
Message-ID: <2026-12-03-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
References: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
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

> So an alternative option would be instead taking patch 1, aka commit
> dcad6dd16e87 ("drm/display: bridge-connector: attach the encoder to the
> created connector"), so that any of patches 2-41 won't regress, if applied
> to sable branches.

Queued patch 1 for 6.18 as well, and kept the revert, thanks.

-- 
Thanks,
Sasha
