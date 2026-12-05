Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A2B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70ADD10FC16;
	Tue,  8 Dec 2026 15:44:10 +0000 (UTC)
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE81210ED07
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:17:47 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=; 
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483866; v=1; x=1797088666;
 b=NaZZEOKP853R70/poryqEeBzRuhPSzmdFE/9aAxKtJPv0t5IZw7wXsIE+bkV/gh9P4OY39Lb
 RvtS/r4bEYLEqfrx2Qi1RAV0iVIIeb2mpO2fhowftSlvC1FJCgtIWPMjfBne9vIyjefV/K2UUvt
 mscYwAWUcxfnDfar8m1ApsAEyxjq51LuuYOGojkF+Ra12A+U7DFtUSaX51AKqvkuAqGt4sZgnv5
 nq3s8SIIzNf1DNcGHHuHFUmsA64MVhY5jmr3YWZW9T5MqPvi2/EoW0QiNNUy3/evoryIvTnsTEL
 14XvaY7Kujz0JvWGMXJ5wk3QTcZIrGrrGzG+/4kgGQC4A==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 2ea0d1a782be4478;
 Sat, 05 Dec 2026 15:17:46 +0000
X-Mizu-Trace-ID: 2ea0d1a782be4478
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 15:17:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: zinan@mieulab.com
Message-ID: <e798fca4f10331d4dacb80722925fa061fcd7202@mieulab.com>
TLS-Required: No
Subject: Re: [RFC PATCH 0/2] drm/meson: add HDMI support for GXLX2
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Kevin
 Hilman" <khilman@baylibre.com>, "Jerome Brunet" <jbrunet@baylibre.com>,
 "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
References: <20260718111527.119231-1-zinan@mieulab.com>
 <ac5ef957c03ab3bf3fdb464680f3b024a883aefa@mieulab.com>
 <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please rebase on https://lore.kernel.org/all/20261123-meson-drm-create-=
hdmitx-phy-v4-0-3fb94f5534ca@aliel.fr/ and adapt your patch.

Hi Neil,

Thanks for pointing me to Ronald's series. I rebased the GXLX2 HDMI
changes onto v6 and posted the revised RFC:
https://lists.infradead.org/pipermail/linux-amlogic/2026-December/031503.=
html

On the HG680-LC, I tested 2560x1440 at 74.97 Hz (304.250 MHz), which
exercises the GXLX2-specific PHY setting. Stereo HDMI audio also
worked at 2560x1440 at 59.95 Hz.

Thanks,
Zinan
