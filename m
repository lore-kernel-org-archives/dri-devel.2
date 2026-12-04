Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4945606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=131F4hZN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8518112E26;
	Fri,  4 Dec 2026 09:21:19 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 407F0112E04
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=1W+JD2HIJ6pQh3Hw/OLun3O/1KSqJTCuYRpjEBg2wSI=; t=1796376072; x=1797585672; 
 b=131F4hZNW0Ui7sb4xYx9XN/JV768MPVhYAl59iH+YtoRYmGYPWrK8DWnER/xVgJzUgSvWy5mXMi
 MlqKSmdz0lwahNcq3EoRmSjRj9Kd/wYiXVXsywBCxh7zZKUngcVC1+7P6YgoL7fQDeiQXdgySDdR6
 oqD5eQtKugs9XxjQogniQr2b22QH1oszf4kzkkipau6uxtO93ouxBg8e9ZvayCXqhGAxt2acOXDvV
 iQREnJWo83kqNow8QMKsp/O0XkBq0iIJKSlSrFbYm4CpdDeCJE65XR9OiIw6PtjxsCwt0YqoN+cP8
 HT+Fhz3htPiJTavlqnHua1ta2K340kqAuS+w==;
Date: Fri, 4 Dec 2026 10:20:52 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Alexandre TORGUE <alexandre.torgue@foss.st.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov
 <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Christoph Niedermaier"
 <cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, "Tomi Valkeinen"
 <tomi.valkeinen@ideasonboard.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <kernel@dh-electronics.com>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] ARM: dts: st: stm32mp15xx-dhsom: fix bridge
 reset polarity
Message-ID: <20261204102052.4378de32@kemnade.info>
In-Reply-To: <1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
 <20261125-tc3-reset-v2-2-32eefcaf1460@kemnade.info>
 <1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 09:15:42 +0100
Alexandre TORGUE <alexandre.torgue@foss.st.com> wrote:

> Hi Andreas
> 
> On 11/25/26 12:37, Andreas Kemnade wrote:
> > Reset is active low. It is apparently set to active high to work around
> > a driver bug but not to indicate an additional inverter in the signal
> > path. Correcly describe the hardware.
> > 
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >   arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > index 518c269a1dba1..6342a6e757c12 100644
> > --- a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > +++ b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > @@ -35,7 +35,7 @@ &dsi {
> >   	bridge@0 {
> >   		compatible = "toshiba,tc358762";
> >   		reg = <0>;
> > -		reset-gpios = <&attiny 0 GPIO_ACTIVE_HIGH>;
> > +		reset-gpios = <&attiny 0 GPIO_ACTIVE_LOW>;
> >   		vddc-supply = <&attiny>;
> >   		status = "okay";
> >   
> >   
> 
> What are the changes since v1 ? As Sashiko mentions, it looks like a fix.
> 
This patch is unchanged.

The issues Sashiko had with v1 went away by changes in Patch 1,
Patch 1 causes the gpio framework to fixup broken hw descriptions
so the bridge driver can use it correctly.

If Patch 2 is applied without patch 1, things will break. If there
is another user of the hardware description with a correctly
behaving driver, it will fix things.

So Patch 2 should rather go into v7.6 or through the same branch as
v1.

Fixes tag would be:
Fixes: 77a5fde00b9a8 ("ARM: dts: stm32: Add DT overlays for DH STM32MP13xx/STM32MP15xx DHSOM")

Arguments pro Fixes tag:
- from a point of view of a hardware description provider, it is
  an important fix

Contra Fixes:
- does not fix a practical problem using the linux kernel.

Regards,
Andreas
