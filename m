Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FAD606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBqUsUgO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D007310E065;
	Wed, 23 Dec 2026 14:14:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A62F10E065
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 14:14:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34C1F61F6C;
 Wed, 23 Dec 2026 14:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9AA1F000DA;
 Wed, 23 Dec 2026 14:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798035289;
 bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=oBqUsUgOtBd+6Np+L/ypDAtGpgjTU68mryPnyXMRu1/3Hpkt7HZAY1onEdQyOVYaG
 majxVZHiM+TqLEELuS4B1NkFYAHYXWFFcel9J2HzD0VML5TsIh2UyIXeiRett9vTL7
 6AsqYxSOF6W2GFO7GiMCNXt+jNrL8t4pdjKlOlSxDjcOnPZ7HUULESIg81VSl3FVEO
 Ac+pEztM7d74vY6AyXvwTCA870YYzACLp+WfjUtnV66CgSBv4TuUsB0tUmkiESSjvl
 HdnjRDZ8jHlTyyi1f+ufiRQRXoOlAxHgYTumJMl/KYyS79BanyehZ1WGQA+0ithxT8
 z+p7aPUKnqJvg==
Date: Wed, 23 Dec 2026 19:44:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: chunfeng.yun@mediatek.com, vkoul@kernel.org, neil.armstrong@linaro.org, 
 chunkuang.hu@kernel.org, p.zabel@pengutronix.de, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Message-ID: <ayvXAk3qpo7eAMG0@debian>
References: <20261130133459.85739-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130133459.85739-1-hppiscas@163.com>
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

On Mon, Nov 30, 2026 at 09:34:59PM +0800, Pengpeng Hou wrote:
> The device-tree probe path creates its own register map with
> devm_regmap_init_mmio(), but PHY_MTK_DP does not select REGMAP_MMIO.
> The legacy platform-data path receives a regmap from its parent, but
> that runtime alternative does not remove the MMIO initialization
> reference from the driver object.
> 
> Select REGMAP_MMIO so the PHY driver has the backend required by its
> device-tree probe path without relying on another driver to enable
> it.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 5cba2e8177fa ("phy: phy-mtk-dp: Allow probing with devicetree match")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
