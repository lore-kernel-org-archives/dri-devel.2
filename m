Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8C8606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=BIvTDfi+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E683C10F8CB;
	Mon, 14 Dec 2026 17:25:03 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2CE410E011
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 16:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
 s=protonmail2; t=1797179989; x=1797439189;
 bh=txjk+j79AoC0R1ABlaD8PI7VX+/sp7LObjeL75UQi0E=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=BIvTDfi+97WyCmLi/oz0DckyUYmrLVKaOrtICRCz7ZDXrSBG+C4Q3N0gxrxRqA+43
 pCeV3rYfauh0eMBQQhsUaF/9yVjH9juefpyx+9++tQJqhCNBo1V1eEkO1sgkVd3Epl
 wMBojXVSDkNENOCdq+7FByPOCwE3e60ZGeWhQIM3rveOLL0OX3aU+nNMWiDyiVtClx
 N4JwX3VpsWfsGEIiDhpP7/yrn4XWV6Oqjf0c+sGBP6driO99hCT+hietFw1Gn/odjU
 TuEaPAKR2OU+w1dHVvYefmrzJxIZB2Nn8KHREmn46E83+IqyJQfL8QbE0tqiZb5GA4
 MXlb/zdY7qYDA==
Date: Sun, 13 Dec 2026 16:39:41 +0000
To: Bjorn Andersson <andersson@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: panel: novatek,
 nt36523: add the Mi Pad 5 Pro 5G panel
Message-ID: <d27d430a-5de7-4250-a93b-a37d79d9c2db@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
 <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: bd84875db6317a1a16950af0e5fa12f989ec4e73
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7.12.2026 15:16, Dawid Wr=C3=B3bel via B4 Relay wrote:
> From: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
>=20
> The Xiaomi Mi Pad 5 Pro 5G (enuma) ships the same CSOT panel as the Mi
> Pad 5 Pro (elish), so it falls back to the elish compatible. Give it a
> device-specific one in front, so a later difference does not need a
> device tree change.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wr=C3=B3bel <me@dawidwrobel.com>


Hi Neil

This binding change has been on the list unchanged since v1 on July 30
and has had Krzysztof's Acked-by since August 4, but it hasn't been
picked up. It is the only remaining dependency of the DTS in patch 3/3,
which Konrad and Dmitry had already reviewed as well.

Is anything blocking it on your side? If you'd rather it went together
with the DTS, an Acked-by would let Bjorn take it through the qcom tree.

I will much appreciate your help here.

--=20
With Kind Regards,
Dawid Wrobel

