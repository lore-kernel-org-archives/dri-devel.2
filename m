Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E1D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=XNmY8U5e;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lXg/jjZv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7035110E177;
	Wed, 23 Dec 2026 09:29:01 +0000 (UTC)
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3825A10E177
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:28:45 +0000 (UTC)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 9508B7A0327
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 04:28:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 04:28:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1798018123; x=
 1798104523; bh=X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=X
 NmY8U5eVzYTsJVuB2UlgknyDF9XOu4von1EkJ9ZUVRpmmYPMvvke37JK4fvduH/I
 gicHA5z/jVKJZqW+XO7XnoOBBxiX5uNYaY6lZj94qf6b7BDNGQlnuiKTrXmtQbm3
 Z55rDbyx+HhFyoIzfngkhyhjeNcjqK7D8+4YmrxNioN4DFbF+YSjOQlRYO3rwBBg
 xEAIZgi4trfXPn8kuubbfKjhrNuUoLQpiF9qxBZmuN+jDwUbLGLDK4LnEIoqrUqV
 SPZK9s6MXQJVsNfsUE6oax02TbenYQaOjAQbZ50NjD3JjYTEdnF5cJR/aDMFqQ/g
 sRZguREEymhnAx58EG/eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1798018123; x=1798104523; bh=X
 2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=lXg/jjZv3yW38qxpo
 RQ5oBhl1419u5TvRHUAQRm7E0I+UHDUNbnWGnHv2FvL0gJR8/7gJO2t4CBCaKQ1D
 O/krdfsh31DTEx+qoNZtw9qRa09vB1J6DZwY0+cVZ3JVZrGXFDjMXbdlhdOsF8Tp
 7DWRCooKLXnGHAD90GVNgEzQ3PH/qU2Ho+YS6t/KcRRRzdFynAbc96k/grtRx4YF
 AqKy6xNjFyDPpfPJccP4KRHk3SFVjfFDIqaSNv82ttZi1XCrjem+PTe0p2ptpbsI
 X5l70c6+qEo5q+mDgQKeT/t+5j/IAkvZJ/s1Zdz71FNOll4aualX/edYyHOETDKi
 GScMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798018123; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:X+EsijsRtRDIy47ghxsPg08ghK67XeBBkPGSonzxH6hsDTn
 0oW5wQZdks/i2Ap/Zd8iY/oVNhJCO7lAL18R5BVyAYqDRLysb6LltkjYVcEZ6XHv
 yQrwQLZh5d6lle7UlaFAaYtuQO9pMFosq88Ety9qS0wSnq/rooOHDvxLxQzSyxM5
 2SOqcXSIiRdYlusN2L2z5BqUkose4QoJxMhtPbgQPcfHUak6ysvUGa1F23R76ZV1
 NyT4BKggn8rNK27nfRz8SAOq0vNkjQB0nJTiaK6f3wHX4/VOv39lTHmTPQJ8w3JY
 DU4iKn2z9xjBvhFAlF+aJqxRwRW9wXk0f5+m0YQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:cbhxwrejNn9lgqI1ZO3iNDwWWjEUGbkB2qiVF0y1sww=:X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=;
X-ME-Sender: <xms:SpQrax6rT1PUbuvUzaqrL3d2yw_Bpubwmqs_Yn6aNiduAHftxNiIOw>
 <xme:SpQra5TkhVeX9WZJ5F5QdE3DxFbnY8mqIhLB8YEWcbTsV0GOUdcIrIpTDTDOdheUJ
 U4tAUIkBFhqV6NLgZxltq-IkxKIKuT5XrRllL7dO2xK3JvdUeIxbEo>
X-ME-Received: <xmr:SpQra-nqlUz2rTJvppHkEHV71rpPKTPsaADv-wqkiUzuEz8aXQnoYYp9o3_E01v0s1sGOSxHaPRocBHVw7FY8dkmswh9fZ_q4cqTl526Pg>
X-ME-Proxy-Cause: dmFkZTFQIFqK+Gx/yK4j16+7VZK85joRGMJLtopV83nryAlxfcViyqL3/akkNiFHndSVZS
 JimlttwIYLtal8L0bG3tsvn2iZz0eAtttOr/Jj2yXqzGZYdcnac9mg1uVqz1by0CDcvM0V
 8MMV2iV7aFShA3aw8adAmZgAhcHvDZ0rinFpvZpKVciwXiTagfklSOHU4xKMywRhFJhUk5
 cZgjd7wtaPFsjVqYW5a80t4yV4qVN2/hdlIWwfMBod4yXT+9XjIt9OimjvWiMdqBcq0u8Z
 eMiCeHAoEJN+BrSXMrEiopeB5UeJ1n0IidsHmSKmZ/P6Dqw/OsF2PqAwT2iKRmy6hVLwsP
 wJo0SaBg5PMp8w5u5yHbFh6kG+LplDCobgjDx+cVv1WxIg4rq14Bl/IbGqNLvcE4LDBSI8
 XhK3/vB89nA1Nzzg98RmUY0628v+0HIQ0woHDTUe1quMuq6oJEZE11fsFs7d06oXRsKV4q
 Z2PbgFJPRRpAKS5Hx3gtkSsUuu9lmmpRk0rvSRUAaSuwvvLn1k8jw8xisv2fxxJWc9qP24
 NGRP5sebR9GirYq2wSh3iwlegaY3HddRCRLoBwe1FBaINIzWh7M8V0zbNaIz7WV9TXxzbO
 m5a71RqwSSqOUE3WRPRi368RZBw4m0XJlM/1U0KxuWJ9yg3IuBqCRpNx+dDA
X-ME-Proxy: <xmx:SpQra1R_FQUARxNVvUKC_jwHjk1ZPLnL53cUkErw_GcEL80mu4GbCA>
 <xmx:SpQra9uzJ0h6bmVsW24bJbUN8P0Mm7xtLasCxXEa81H44cmk7puBhQ>
 <xmx:SpQra27JDFBsWAfvuSlsJylvxrt7k6UVeD_ApUaX6lTrXd_Z7RT94w>
 <xmx:SpQrawgItggJHAJLQ4CnmfOdcjxVUoaQxliktnmlDvA2tRSdDxyW5g>
 <xmx:S5QrazzF2n1VWgOJBAbjV23rjZo2O9XeTTFI6s2DAbC8BAh-aSwcq2b_>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:28:39 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add rockchip,
 rk3576-rknn-core
Date: Wed, 23 Dec 2026 22:28:17 +1300
Message-ID: <20261223.reply-v19-2-rebase@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179795421476.221401.13470484182166941515.b4-reply@b4>
References: <179795421476.221401.13470484182166941515.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, Krzysztof Kozlowski wrote:
> All this will conflict with other patches in-flight, so be sure one of
> you rebase that part correctly.

Yes. If the RK3568 series goes in first, I will rebase this on top of it.

Jiaxing
