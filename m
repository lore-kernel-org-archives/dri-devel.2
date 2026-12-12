Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E0E606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vAFuTSJC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 904BB10E4DB;
	Sat, 12 Dec 2026 22:23:10 +0000 (UTC)
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91F5F10E4DB
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 22:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797113469; x=1797372669;
 bh=PCpFKz4mwt48V/j676uAWgThwYphFcUf6896Z6QyubE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=vAFuTSJC8OLsZuMUqIa73IkAPE/y9H+P8BpRaZxvRsM6Jtj3t/ivGI4T0Nf/yxSlX
 zyiG8XiudEfZWiwUXNbsu03mL2zgXiaOebJWBBSd6mZDlUhntKbxawCBqynK85XOlH
 p4TqZHO8aRXHiKLehrGyaYtfJAXXZNFwM0WYmoClzgMXibHkNrfTaHxPgkFwDueLbj
 hoPxjHt7IEK5kgz4k4Xpmx4QUBq5/8v8IPC0+Vqbosk9EfxADeEY3RRxxxak3h4yTm
 HMpLpQTqPHvRolroBQ91DJpzfG1k6gjcfrjUXPa4Fg+6UwEXOdckuLmsIcddoITeTE
 dFiRWyH4NDNsg==
Date: Sat, 12 Dec 2026 22:11:03 +0000
To: Daniel Thompson <danielt@kernel.org>, Lee Jones <lee@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Subject: Re: [PATCH v3 0/2] backlight: add ktd3137 support
Message-ID: <UNTB3Q6pvBXvfJUGUQGnQ_6mu1Eb29Y8s1XkgbF1AdTCakgnqjqEqnFZNqujxvtCDfbNfUCwCxrY7ZiBo3QGULydQ6YS9eOTaYO8_DLWAWo=@protonmail.com>
In-Reply-To: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
References: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4a46581a17abcadf27647dad30d801847038e368
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 12 Dec 2026 22:23:09 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, November 17th, 2026 at 7:41 PM, Roman Vivchar via B4 Relay <dev=
null+rva333.protonmail.com@kernel.org> wrote:

> This patch series adds support for Kinetic KTD3137 backlight IC. It
> supports linear brightness range from 0 to 2047.
>=20
> While the chip supports PWM and MSB modes, they weren't included, since
> MSB mode supports only 8-bit brightness range, and PWM is not enabled on
> this board. I have checked other Xiaomi vendor kernels, and their
> configuration appear to be the same as on my board. I'm not aware if any
> device uses PWM mode with this chip.
>=20
> This series was developed and tested on the Xiaomi Redmi Note 9 board.

Hi Daniel, Lee,

Gentle ping on this series. It has R-b tag for dt-bindings and addressed
comments from v1 and v2.

Thanks,
Roman
