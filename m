Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151D8606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EKToVt3d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E59510E175;
	Fri, 11 Dec 2026 08:13:52 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97D3F10E175
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:13:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 69BD21A1A47;
 Fri, 11 Dec 2026 08:13:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3A39760223;
 Fri, 11 Dec 2026 08:13:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C3E7911ED0761; Fri, 11 Dec 2026 09:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796976821; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Gs5EegGjSfv/WIC9GqCwW0vjzNBVIDKr4XK5Egv9wyo=;
 b=EKToVt3dHn61TvEMx+QewiYx4R2YeCWNcukjy5I17j+lnsCZhDSVwiALnCWNpkV4/4Slr6
 Y8jrO650fnZDTerxccEiWHAm7QUMC3AJq81wsvKJcblq2uxIJWFflC07KfyO0WjFjADv5f
 9cy5lfaf1peSmpe6hJwc27FAw/G18tac5PKahEbgyL/CVXLABrzF0XNeqSsTvbt/AP6Uu9
 eS7++TsDsPl6lvh+3yVExDr4HEmFYmSX/kxzPX3aVl/g5pmlrNyTph7r4gcjGUDJmkny8k
 03x4ZUZanEWaXdLZJTeFtL8k3twbPd3P7Nd/X2qs3iUueA8KghrAWKe7gNNNnQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:13:32 +0100
Message-Id: <DNHR471172NM.30CPAX9I2QXNU@bootlin.com>
Cc: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>, "Srinivas
 Kandagatla" <srini@kernel.org>, "Loic Poulain"
 <loic.poulain@oss.qualcomm.com>, "Igor Opaniuk"
 <igor.opaniuk@oss.qualcomm.com>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <linux-arm-msm@vger.kernel.org>,
 <linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Riccardo Mereu" <r.mereu.kernel@arduino.cc>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Dmitry Baryshkov" <lumag@kernel.org>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Xin Ji" <xji@analogixsemi.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
X-Mailer: aerc 0.22.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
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

On Thu Dec 10, 2026 at 5:14 PM CET, Riccardo Mereu wrote:
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
