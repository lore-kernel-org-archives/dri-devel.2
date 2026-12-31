Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F380606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAw9JNmc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08EB110F1CA;
	Thu, 31 Dec 2026 02:19:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B3F710F152
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:18:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 24F4E61140;
 Thu, 31 Dec 2026 02:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9851F000DA;
 Thu, 31 Dec 2026 02:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798683529;
 bh=w5p2cbG2pfmVuU8dZmjZsZZfGUsJlA3vEE63Mjq7xcg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=RAw9JNmcZbdd0eeKzzGP29LkttVRUwgX2Lwu3XGC9WjFmpvfkWulMqZ0/kUVzrDgs
 qQE+tDO/qTVWXTe9zTvGn12iWlCBB1kdFvGfxq5dMLyTc2SrDIlp0cOnPoTZNnCwYy
 qs2RKBo9QOhynZP2rBaC688g83iKR06md3ui8svnytXan1A6wgjCWe/V/aNWMBq6jf
 sGvre4iJ26IHLrOVW+dYCmseSORTDzd671AmCtOW/eRa0/le1oZa7pa3uvBv/gkxSX
 f1E+Ks8ti/zEnFRECsV6rmqBQ3ADWLU6AeXlndWSD2QdSy8UGrmhSSFddkblDvNjaE
 +qzGmQyaUe4Eg==
From: Sasha Levin <sashal@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Maxime Ripard <mripard@kernel.org>, hjc@rock-chips.com, heiko@sntech.de,
 airlied@gmail.com, daniel@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to
 devm_drm_bridge_alloc() API
Date: Wed, 30 Dec 2026 21:18:47 -0500
Message-ID: <20261231021847.345967-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231021417.335342-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-439-sashal@kernel.org>
 <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
 <20261231021417.335342-1-sashal@kernel.org>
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

On Wed, Dec 30, 2026 at 09:14:17PM -0500, Sasha Levin wrote:
>Dropped, thanks.

Sorry, that was too quick. I've dropped it from 6.18, but I'd like to keep
it for 7.3.

Since 17805a15d175 ("drm/bridge: add list of removed refcounted bridges"),
drm_bridge_add() calls list_del_init() on bridge->list unless it is an
empty list head. rk3066_hdmi gets its bridge from devm_kzalloc(), so the
list pointers are NULL and list_del_init() dereferences them when the
driver binds. This is the case from [1], where the conclusion was to
convert the driver.

7.3 has 17805a15d175, 6.18 doesn't.

[1] https://lore.kernel.org/all/DLKSY3W6CGW1.3C0J6DHKV8P2Z@bootlin.com/

--
Thanks,
Sasha
