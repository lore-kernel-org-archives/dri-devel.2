Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68742606A697
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvHcxqGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A287E10E2F1;
	Thu, 31 Dec 2026 02:14:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1186610E2F1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3555F60F08;
 Thu, 31 Dec 2026 02:14:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDFD1F000DA;
 Thu, 31 Dec 2026 02:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798683259;
 bh=hX9bRaAyIbgonP1QbetknnsPikvX4bOlYXg2xKRnsOY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=XvHcxqGbyS8WHmGiLTd+6tOMNA1r/blqgrDws0JYWB8WCOLSLhAGbKyBqKt6T88uU
 LC7eYzGASMMasptBAYDivgIhFnbjNg7dPoERxXCkRswcOU65k341ECXdpKd0hKRwv0
 tswrb7xpzvrmTiWgGBGACF7yo+TnT/o4XAiKScJfUEX/BlhDZKR7nCMkVwDQrgCPMr
 +6Ymzx0lbeI2CXDUoB7QQGLm/9IKN36krOA3zLU9iop+25aVSb7equcJtuU1UJswPV
 zJGXybgMGI3j+BP+0osPR8UMqTWWBYErT+ZINIeRCRIx3aA8vJ7Nre0SPXWoZfxr8k
 84QJ3CRbQ4IuQ==
From: Sasha Levin <sashal@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Maxime Ripard <mripard@kernel.org>, hjc@rock-chips.com, heiko@sntech.de,
 airlied@gmail.com, daniel@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to
 devm_drm_bridge_alloc() API
Date: Wed, 30 Dec 2026 21:14:17 -0500
Message-ID: <20261231021417.335342-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-439-sashal@kernel.org>
 <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 09:56:31AM +0100, Luca Ceresoli wrote:
>Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
>should be in a stable branch. It's converting from an old to a new API, so
>it's a good patch but not a fix AFAIK.

Dropped, thanks.

--
Thanks,
Sasha
