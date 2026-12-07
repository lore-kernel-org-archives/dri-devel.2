Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72A8606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzZS05fn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3729610F5AA;
	Mon,  7 Dec 2026 19:14:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AACB810F5AA
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:14:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EF4961476;
 Mon,  7 Dec 2026 19:14:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453351F00936;
 Mon,  7 Dec 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796670870;
 bh=L5RZx/gTHKUTkPm3dUibGzV0ZQuRx7lp/kIuPmRFql4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=PzZS05fng/uQWAqUWlo2lhhVcGEZx2Ngo5of1VkFo1nVm2ehNZmwL9pkegqk9bn4E
 l8WqqN+8fB7aVmU/WwMnNzj92N9oOCiRtT7h5plznG1vqWhBkl7t3CkhCHK+MDW8w1
 ZjYbXOZ4qp+NTJwugzlL4RnK1wnAqejw2CHAYQ4ZuILI99d6kTqOcY4Gw4ofl3Hxct
 lFC5toJ6WFP/fiEYR9tKcbx0JJZZrnwJbIsQKNK4LiJKEaqyciCqtPp8mFxjRUL1OW
 auiPKiBZ+JuBQIEPitUsizeqsGISqYIOGhU41x4MoNcg0AhmN32EVomxI7FZ3p0Q6L
 peqdAx0R+jqOg==
Date: Mon, 7 Dec 2026 19:14:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 thierry.reding@gmail.com, sam@ravnborg.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 Wang Yang <yang.wang-wy@siemens.com>
Subject: Re: [PATCH v3 2/3] dt-bindings: display: simple: Add Goworld
 TFM19048B panel
Message-ID: <20261207-deskwork-coronary-6c3a36d72578@spud>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
 <20261207150206.561354-3-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="PZYSLcuMN1KYbSlw"
Content-Disposition: inline
In-Reply-To: <20261207150206.561354-3-alessandro.zini@siemens.com>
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

--PZYSLcuMN1KYbSlw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--PZYSLcuMN1KYbSlw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcFkQAKCRB4tDGHoIJi
0jwaAP0WoGHOq8o61nW+ML8iBR5v8tAZpjpmFeuoX9B6iqEqegD7BE0X4FpvkIiL
SmbNkjPFwpPu3eUlowt6xC2hn2cFdAo=
=Z9rm
-----END PGP SIGNATURE-----

--PZYSLcuMN1KYbSlw--
