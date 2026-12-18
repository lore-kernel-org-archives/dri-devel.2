Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F4D606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gvOdvtfv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D47D810E467;
	Fri, 18 Dec 2026 15:30:45 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 747AA10E467
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:30:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A8D254E41A2A;
 Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 76FCC6044E;
 Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E6E72103C1017; Fri, 18 Dec 2026 16:30:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797607836; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=+LaTu6W1F1+EqjVtTd4uxLdPnvcj/zOkjL32lMMyans=;
 b=gvOdvtfvwa2GyDRq7VM9VGnq7ecLhd/eb41Ytr1wYfsj0bdKjPE9Yjod0rr+rOb+XX5ueC
 xZQW7/sfiPAgW4f0oFxVJPmNhP7eOZp1MPjMG08waUioPgs8Q356r9+ofVzSu7JP9daLn2
 pmrAN3O+PCkh8RGdhQ5IQNHApYYxuorfFHiL904rud/IclwTFW8+fogTNv3uxrlRPDVK/M
 V5klh6zh1ND4fziX4sb2z1K1tXXO+/Nj9/fHdnyuhq9h0J02OuqfjQRdS0n+Vz9wOB/+CN
 JgJfoM0zqm4SIVBrPK4vfFtanEHQD2esbPaEGxi7BrL14QxdTQkGOGA+mUsQ+Q==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:30:25 +0100
Message-Id: <DNNYSIPRFU3W.3HPKOPUU7126I@bootlin.com>
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Xin Ji" <xji@analogixsemi.com>,
 "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] drm/bridge: anx7625: Fix register access in low-power mode
Cc: <linux-arm-msm@vger.kernel.org>, <ayushi.makhija@oss.qualcomm.com>,
 <rajeevny@qti.qualcomm.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Salendarsingh Gaud"
 <sgaud@qti.qualcomm.com>
X-Mailer: aerc 0.22.0
References: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
In-Reply-To: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Arpit,

On Thu Sep 24, 2026 at 12:33 PM CEST, Arpit Saini wrote:
> The INTERFACE_CHANGE_INT_MASK register was accessed outside the
> Type-C initialization path added for minimal Type-C support.
>
> On platforms without Type-C support, this causes the driver to access
> the RX-P0 I2C client while the ANX7625 is in its low-power configuration.
> The access fails during probe and results in errors such as:
>
> [drm:i2c_access_workaround.isra.0 [anx7625]] *ERROR* fail to access i2c i=
d=3D3f :39
> [drm:anx7625_i2c_probe [anx7625]] *ERROR* fail to write i2c id=3D3f :43
>
> Keep the interrupt-mask update within the low-power-mode check block.
>
> Fixes: f81455b2d332 ("drm: bridge: anx7625: implement minimal Type-C supp=
ort")
> Reported-by: Salendarsingh Gaud <sgaud@qti.qualcomm.com>
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>

I saw no follow-up or v2, is this patch still current, or obsolete?

In case it is still current:

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
