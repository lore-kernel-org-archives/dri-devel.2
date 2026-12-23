Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FACD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmCQygIt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7F7810E637;
	Wed, 23 Dec 2026 12:33:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22A3A10E637
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:33:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3393361F49;
 Wed, 23 Dec 2026 12:33:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8C41F000DA;
 Wed, 23 Dec 2026 12:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798029185;
 bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=lmCQygItMPbiv/nZticO962vMKpsvKR2tEpWNkdw1ofE7PHwLUS7F9Cvibdnd7tut
 6ObvtS+eDHZ53f8tMSIBdkMLp6CcjCiDV5OZUrPXkt6QYERr9oJC9R+D+tePrIjZ7y
 NnApSqifXKdeAMcAsj7m6kAYDthZFP18tJuTyu8kqkaY436RO+uO57bF3S+JfFh9Ba
 BGc5AZkIztzieKwMTtMin/oLMhZmzaZ2Vds5uAorXeC2cNaXp+5ojO/A7di9UtRuh+
 tgYh56TKH0IAZjhNvaxmZxMzl1fBZmkV93sEwvSzFu+pIZWn/v3g2JpASVnex1wZ8W
 GHUShLai5dhlA==
Date: Wed, 23 Dec 2026 18:02:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, 
 chunfeng.yun@mediatek.com, vkoul@kernel.org, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, jie.qiu@mediatek.com,
 junzhi.zhao@mediatek.com, 
 neil.armstrong@linaro.org, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH v2] phy: mediatek: hdmi: Fix potential stale PLL provider
 on unbind
Message-ID: <ayu_QHX37fvT1UW9@debian>
References: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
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

On Thu, Nov 26, 2026 at 09:06:22PM +0800, Tian Xuechen wrote:
> The HDMI PHY registers its PLL with devres but leaves the OF clock
> provider registered on unbind. Publish the PLL hardware through a
> managed provider so it is withdrawn before the PLL is unregistered.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
