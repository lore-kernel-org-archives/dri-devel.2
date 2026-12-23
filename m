Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFA0606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBuwoVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4239D10E230;
	Wed, 23 Dec 2026 13:11:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 821B810E230
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:11:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B5B8F61CD6;
 Wed, 23 Dec 2026 13:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561421F000D9;
 Wed, 23 Dec 2026 13:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798031464;
 bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=XGBuwoVteRYHlBu8XmKr3bbadqvZ5Q1zTL1t7EPPwa30NNvDHQYmPzZsepN2ucZMU
 78pA7Syv6dLhIBi0TlvCswOlM1i0m89q6MaR29PsVe2QZ2MVEg0qiLoNCIalo9yIyQ
 GxzGmQFXFv9DWixHxA2urt+URoFLOlMqy1X+AfRd27DVlvKMURVPr5W7nS4TVg7ZOw
 +k7Z4iUT1svZhTKFMqVtCMVt3+7pJp2hizwQmMx4iyay/GYOZJ1zb8a57VCeInOulL
 PHEYXFFCmzx97QSCobp1uPDXXK25mul5y/VUroAKCz6+W/Y78/+Ar10bewWarjKmmE
 tbO64O/pCAQww==
Date: Wed, 23 Dec 2026 18:40:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hank Liou <hank.liou@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 CK Hu <ck.hu@mediatek.com>, linux-phy@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] phy: phy-mtk-dp: Suppress sysfs bind/unbind
Message-ID: <ayvINtKHfSm1n5IM@debian>
References: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 02:12:56PM +0800, Hank Liou wrote:
> mtk_dp_register_phy() registers the "mediatek-dp-phy" platform device
> as a child of mtk_dp and caches the struct phy returned by
> devm_phy_get() in mtk_dp->phy. The PHY driver still exposes the sysfs
> unbind attribute, so root can unbind the child while mediatek-drm-dp
> stays bound. devres then frees the struct phy, and the next
> phy_configure(), phy_reset() or phy_init() call from mtk_dp uses freed
> memory.
> 
> This was observed on a MT8188 Chromebook running a ChromeOS 6.1 kernel:
> after unbinding the PHY device from sysfs, plugging in a DP monitor
> panics in phy_reset() from the HPD IRQ thread.
> 
> The legacy PHY device is only created and destroyed by its parent, so
> set suppress_bind_attrs to drop the bind/unbind attributes and let the
> PHY go away only together with mtk_dp.
>

Sigh! Someone needs to fix the mtk_dp to use OF based PHY lookup.
 
> Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
> Signed-off-by: Hank Liou <hank.liou@mediatek.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
