Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59374606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ8Q3gi9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9F9E10E00F;
	Thu, 10 Dec 2026 10:42:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B057110E00F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:41:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA47C601D6;
 Thu, 10 Dec 2026 10:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059821F0092B;
 Thu, 10 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796899316;
 bh=H1DZL6jskfH9bs+h9QagKbTPIgMH7723XOX8kntep2k=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=FQ8Q3gi9kaDNi5PxgZFNj3foigG9tH0ixetJwppp4hcUBywnsVhk3dXvcElrMYtLE
 2B7miqwyAHQNVwrDu25RlOQRUy8gugE24ggTOYx6nqmb7G5PAMizJxiHoDbQ0PUlyU
 DPmbm0EXrOHx1sI7b1+9t9q9c1CmFI749jJ8zRN1V48q3C8QJj+D17gc5T7XxTuMWx
 dDH1Ko38FOtw0qYDzfYZq9dTBJkMW2QlyoClUIX/R8DgkI+fSgOxIlPbpk/uzifBIC
 Yds/snqAGeXRiBs9ihKKbWkC2/s2bRjoJwKsl6Fw9mnQAWLBFIeek4dKL/sqOk/p/E
 7NPWxSygY4V3A==
Message-ID: <c1be8df1cbd2a4f50cc4288c1c4e21d3@kernel.org>
Date: Thu, 10 Dec 2026 10:41:52 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>
Subject: Re: [RFC PATCH v3 2/2] drm/panel: simple: Keep the enable GPIO as
 left by the bootloader
In-Reply-To: <20261201092651.240295-3-maximpedraza@gmail.com>
References: <20261201092651.240295-3-maximpedraza@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "David
 Airlie" <airlied@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>, "Jyri
 Sarha" <jyri.sarha@iki.fi>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Simona
 Vetter" <simona@ffwll.ch>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Tue, 1 Dec 2026 10:26:51 +0100, M=C3=A0xim Pedraza Padilla wrote:
> The enable GPIO is requested as output low at probe, which turns the
> panel off and blanks a splash screen the bootloader left on it, even
> when the display state is read out and kept.
>=20
> Request it with GPIOD_ASIS instead, and set it as output when the panel
>=20
> [ ... ]

Reviewed-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
