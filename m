Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BF5606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWjz3xqG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F70C10F0A6;
	Mon, 30 Nov 2026 15:17:27 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C474010EED3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:13:43 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so6146136f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037222; x=1796642022; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Zz5icKJdSOg7K3/EAQbeXYNq8TynY/a0+TrFc4xiUZc=;
 b=eWjz3xqGEJhlZjzuJyNCBpPUKuR50S3JJVXIbj450Stj5rRTPZlgRxJAPlfiozsIcs
 jYVLfGOkmxUhbr5FGcLOdDiR582gnjJhFJjkZI4qmCbvmldoJz42G/M87AUfD9cBBZjR
 V9OMKe/yZ1Q39zZ8ebRiUQ1J4/Oqc/QNe22VKx+sYHwtMWeejDy7p5aWcGqYOYO1LIrj
 Y2jKXS0VC7A3Ri1ZOn3b32HxqcXTVHPBuEvHpxisjeoXbqxVQHM9yT/D67Giimjk03BK
 Nd1/sppZpfcpmMEOmGKhaF++CseeV7kPPbI9xYXYUAG0XaAaHl/JJ9smCp5eyu3A6Scr
 tMEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037222; x=1796642022;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zz5icKJdSOg7K3/EAQbeXYNq8TynY/a0+TrFc4xiUZc=;
 b=rCi0yTGIuHDjQ9havluU47aHh2XWziAhRCy+AA3vgqIhXyxfXHr6jKjhzidJAVYxoz
 dd/LxluP1SXtO+jp1At0Z/hwvY67Xp5+Vkgm973vFMheLAr1LQtOETFUWHSXPCu+BE6i
 apTmCmptQX6oXUYVNEXHjJ5kZorj5kYPfU4QNYytfN2bACT0LptpctRjZ3XZZukWAveO
 DEvAYYaRXsPd6euAj+JpuWrBYideSpKlkmFbLwC6AcnUVSjI/yeYaa57T6ea9S+/Oui5
 FbFTb0ZdBmlD+HyVfLPSfZQ90FUkG6GIixHhISS1LTGQvM4JWGdwfmRAh1NvsmFH+bhF
 Le7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEhRSAOrrCXK3K1o2/1iIdkaEbEif+6DfT4SgaTCR8UFP73ovIp/YcWwuD0XtNMmCMGWEK4Orp4ySY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/TCSh6MJEUfrG5fHS0CVcNONokAwT75nsksfMEVQlWJz4Tb/t4
 8o1at/Tjagbs9q/uTJJw/UDioytR1tHzVTImiMwTwE0lTqaEUtgXTG1Jvm5aaHcHCQ==
X-Gm-Gg: AZFdTZemAQe2JmwhTbuZfGtwA8uLtl+mSyE226ln0YF2YpX959GzKtzdYpinuOcDxI/
 yrBgnVgMIAdi1Y25a+jvWgHx4sDK3nJbsk3hVt25FU2lw4aJZ/mX0SQrIO22q9sFmFdy3HByx25
 ir1Go+VZJzXn9dCtCBh6WPr8HaFR83NpLRI0P8rL9sIqqupuXB6dNCmmtpdweEBHLn3VMv9XBh3
 /t2715/m1ORVVtUIAZjpFDkAOsxABW6EuTThxrD77e+zr1e590Q6HtLKYUCAJNksPRfPyNFzscP
 qn/+SYjtkUgT3fIZh7j6NWT/aMGpgkR57R+yk/5i+WJq4iRB3gaLJsxToyAmQlVGbvM68QNJL+o
 ZX6GI5ZuF+V3sQPc2hv/0ncwSPQmtxbBgyOESOw160wjClYCvCAYPBAbYfd58UHDxH/nzYgQwx5
 x5MZ888Tnw+cz9YTHV/HLR37UVF9p4FKE5+b/gnaEWq9jdKGN0eXUFUuLMta+1ElYfRBqHLzBnt
 FuXFWMVRruj/VXcRl1iD1N5pm2ySPvKcTR5H7XF94iWGIAeS/GZSNbum/WAv8DqPZ0KvZSqNTrQ
 vUYBhwKzhtPURf3+mb7bkKpaXvtuOXAETFq0UTo1ZK2AzrIwGUU/g4xbjA1+FkhSCb0xVQcOD4T
 cX7u75g==
X-Received: by 2002:a05:6000:1a8f:b0:499:978:251a with SMTP id
 ffacd0b85a97d-4abb5db73d6mr67750701f8f.54.1796037222011; 
 Mon, 30 Nov 2026 03:13:42 -0800 (PST)
Received: from smtpclient.apple ([151.35.252.201])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm70131340f8f.59.2026.11.30.03.13.39
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 30 Nov 2026 03:13:41 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261130020431.487169-1-gahing@gahingwoo.com>
Date: Mon, 30 Nov 2026 12:13:29 +0100
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: 7bit
Message-Id: <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
 <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
 <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
 <20261130020431.487169-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:17:20 +0000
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

Hi Chaoyi, Jiaxing,

Chaoyi wrote:
> Why not just use iommu_map() to establish a 1:1 mapping?

I tried that on the ROCK 5B+ with v7.4-rc4. It gets rid of the errors
here, but it takes two mappings.

The stall timeouts at 0.23 s come before the DRM driver has a domain.
The VOP is in the default DMA domain by then. So there are two changes:

1. rockchip-iommu: .get_resv_regions = iommu_dma_get_resv_regions, so
   the core maps into the default domain a reserved-memory region that
   the VOP points at with memory-region and that names the VOP in
   iommu-addresses;
2. rockchip_drm_init_iommu(): map the same direct regions 1:1 in the
   DRM domain and reserve them in the drm_mm, before the first attach.

To test them I added a node for the EDK2 buffer to the board DTS by
hand (0xe6810000, 2560x1440x4). Boots with rk_iommu errors:

                             fbdev client off   fbdev client on
 plain v7.4-rc4              10 of 10           -
 1+2, node removed           7 of 8             -
 1 only, node                0 of 2             2 of 2
 1+2, node                   0 of 6             0 of 2

"Client off" is drm_client_lib.active=, where the first modeset is the
compositor's. With the client on and only patch 1, the timeouts at
0.23 s are gone, but the VOP faults on the firmware buffer at the fbdev
modeset, 0.39 to 0.40 s:

 rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and again at 14 to 15 s, together with the two timeouts. So the second
mapping is needed, and the window is still being read long after the
first modeset. I have not looked at why patch 1 alone is enough with
the client off, and I do not know why one of the eight boots without
the node was clean. With the node and both patches the picture stayed
on the TV through the boot, with no black screen.

Jiaxing wrote:
> On EFI boots the address would have to come from screen_info

As far as I can tell there is none to read on this board. It boots
EDK2, then GRUB with a DTB loaded by GRUB, and no efifb or simpledrm
comes up, with the TV on or off. I have not found out why. So here the
node would have to be written by the firmware, and I only know the
address for this one mode.

> the 1:1 mapping has to outlive the initial modeset

I keep it until the domain is freed.

Still open: the VOP bindings do not allow memory-region; with
IOMMU_DMA=n (32-bit ARM) both changes do nothing; and only the first
VOP is asked for its regions, which is wrong for RK3399. If this is the
direction you want, I can fix those and send the two as an RFC with a
binding patch. I have not tested with the clk sync_state series.

The two patches were written with Claude (Anthropic). I ran the boots
above on my board and checked the logs quoted here.

Francesco
