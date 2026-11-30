Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10C5606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:32:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7439710E1C7;
	Mon, 30 Nov 2026 15:32:52 +0000 (UTC)
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB69F10E1C7
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:32:49 +0000 (UTC)
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
 by APP-01 (Coremail) with SMTP id qwCowADXA_4Nlw1rTCwHAg--.12502S2;
 Mon, 30 Nov 2026 23:32:31 +0800 (CST)
Message-ID: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>, Sandy Huang
 <hjc@rock-chips.com>, Heiko =?ISO-8859-1?Q?St=FCbner?=	 <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying	 <victor.liu@nxp.com>, Chaoyi
 Chen <chaoyi.chen@rock-chips.com>, 	dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 23:32:29 +0800
In-Reply-To: <20261128162913.2534854-1-romain.tisserand@gmail.com>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
 <20261127095556.1794628-1-romain.tisserand@gmail.com>
 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
 <20261128162913.2534854-1-romain.tisserand@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowADXA_4Nlw1rTCwHAg--.12502S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFy5Ar18ZryUtFWDCrWrGrg_yoWkurX_u3
 W5ZasFyw18WanrJF4fKF1rZrWfKFWDur1xZw1rWryUC3s5CFs8tFykXayxZFySyrWfZFyY
 9F4Ygrs7K3sFgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbs8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
 80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
 zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
 8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF
 7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI
 8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AK
 xVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI
 8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280
 aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43
 ZEXa7IUYsSdPUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-11-28=E5=85=AD=E7=9A=84 17:29 +0100=EF=BC=8CRomain TISSERAND=
=E5=86=99=E9=81=93=EF=BC=9A
> Hi Icenowy,
>=20
> > I have to copy the ugly extra lane bandwidth logic from the rockchip
> > glue to make my panel work.
>=20
> Then the callback should help you too: with it, the TH1520 glue can
> return its own lbcc from its lane rate instead of the core guessing it
> from the pixel clock. If you try it on the Lichee Console 4A, a
> Tested-by or a comment on whether the hook fits your glue would be very
> welcome.
>=20
> On the GPD XD panel burst mode is not an option: the ILI9881C on it
> gives a black screen in burst mode, it has to run non-burst with sync
> pulses, which is where the lbcc mismatch shows up.

I wonder where is the panel driver available now.

I only found Miyoo/PocketGo things when filtering your name on dri-devel.

Thanks,
Icenowy

>=20
> > BTW is it worth to get a GPD XD for $50-?
>=20
> For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
> DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,
> touch, accelerometer, LEDs and suspend work on a mainline-based kernel
> (6.18 + a few patches); headphones and HDMI are still open. Boot is
> from SD with the vendor RK loader.
>=20
> Thanks,
> Romain

