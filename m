Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDAB606A320
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:37:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 016CA10EBB4;
	Wed,  9 Dec 2026 01:37:27 +0000 (UTC)
Received: from sender5-of-o52.zoho.com (sender5-of-o52.zoho.com
 [165.173.182.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9896510EBB4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 01:37:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796780229; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Okq6SuK3XoJxvuqzfIqk2G7bnHsGgTxfx/9wcVgIH9CstYZAABjIYL2XO0LA0xAD5tamCTJ1jwgk8jwtdNGPFGf3oFjQ92cayRMhoBH31Tum5Vs+KMblVF4CDs9JKFR+ELlRT3TalPFECHIllYpI7FOkYlofViSLU37NAhiVYOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796780229;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=; 
 b=P9r4sSa0XZMBLv9bnO5sNysdxFGCHuHv4VSEExtxNQ47GG3wxmecR+FVCgZSn+8JV3eK3uRvhp1dQX9jAEUHoLCPs3shAf/noG2IwwMVdWkWKtyGekSo11F+mosimV4urTL4aXzVIddpKxLzKpUX3JjjbzRTbH0qfhTlnwqh16U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
 dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1796780227150978.8600681866956;
 Tue, 8 Dec 2026 17:37:07 -0800 (PST)
Date: Wed, 09 Dec 2026 09:37:07 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: =?UTF-8?Q?=22Heiko_St=C3=BCbner=22?= <heiko@sntech.de>
Cc: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>,
 "Sandy Huang" <hjc@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
 "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Damon Ding" <damon.ding@rock-chips.com>,
 "Yuanpai Zhang" <ssp97@sakurapi.org>,
 "dri-devel" <dri-devel@lists.freedesktop.org>,
 "devicetree" <devicetree@vger.kernel.org>,
 "linux-rockchip" <linux-rockchip@lists.infradead.org>,
 "linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
 "linux-kernel" <linux-kernel@vger.kernel.org>
Message-ID: <1a258727a2c.85e1b2da91020.1038216364344112680@sakurapi.org>
In-Reply-To: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
 <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
 <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for researching. I've submitted patch v2, update the resolution to 1=
080p. :)


From: Heiko St=C3=BCbner <heiko@sntech.de>
To: "Chiyuki Akatsuki"<thesnowfield@sakurapi.org>, "Chaoyi Chen"<chaoyi.che=
n@rock-chips.com>
Cc: "Sandy Huang"<hjc@rock-chips.com>, "Andy Yan"<andyshrk@163.com>, "Rob H=
erring"<robh@kernel.org>, "Krzysztof Kozlowski"<krzk+dt@kernel.org>, "Conor=
 Dooley"<conor+dt@kernel.org>, "Damon Ding"<damon.ding@rock-chips.com>, "Yu=
anpai Zhang"<ssp97@sakurapi.org>, "dri-devel"<dri-devel@lists.freedesktop.o=
rg>, "devicetree"<devicetree@vger.kernel.org>, "linux-rockchip"<linux-rockc=
hip@lists.infradead.org>, "linux-arm-kernel"<linux-arm-kernel@lists.infrade=
ad.org>, "linux-kernel"<linux-kernel@vger.kernel.org>
Date: Tue, 08 Dec 2026 20:52:44 +0800
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308

 > Am Dienstag, 8. Dezember 2026, 03:40:18 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chaoyi Chen:=20
 > > Hi,=20
 > >=20
 > > On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:=20
 > > > Hi Chaoyi,=20
 > > >=20
 > > > Thanks for the review.=20
 > > >=20
 > > > 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revis=
ion 1.1, Aug. 2018),=20
 > > > although other sections of the datasheet/TRM mention 1080p.=20
 > > >=20
 > > > Since there seems to be an inconsistency in the documentation,=20
 > > > could you confirm whether the RK3308 VOP hardware actually supports =
up to 1920x1080?=20
 > > >=20
 > > > If 1920x1080 is the actual the limit, I will update to 1920x1080 in =
v2.=20
 > > >=20
 > >=20
 > > It seems there are two chip variants: RK3308/RK3308B=20
 > >=20
 > > The two seem to differ in terms of maximum resolution, but=20
 > > unfortunately I can no longer find the records.=20
 > =20
 > Looking through a lot of the RK3308-variant-datasheets the internet=20
 > all of the rk3308-variants - including the RK3308b (and b-s, h1, h1-s,=
=20
 > h2, j, k) list a resolution of 1080p for the VOP.=20
 > =20
 > So it does seem 1080p is the correct value here ;-)=20
 > =20
 > =20
 > Heiko=20
 > =20
 > =20
 >=20


