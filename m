Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6966F606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuqFfjxp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D292C10E37C;
	Wed, 16 Dec 2026 05:09:21 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC46C10E37C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:09:15 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-387609bc451so1795269eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797397755; x=1798002555; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eZN1XQ3/kynG8uTrqSrZYi7L4afGiBrgqLRuwzkIfD8=;
 b=zuqFfjxpgi7BNi6O0KjL3P6LRRtrjQrREiCQF8dT2j9T+2K/POCiKq9lcaILepzWrS
 /qlN5I+R6DULIqWu7tdaxycO3pwH4wVA6GKszcNMpHHF3IM8+yWgiCvLK5ESfLsbCQM8
 M2BGRfRp+HNakH+sfuh8IhLMEuc+IpChmnwg4470IE1MtkvXa05Y2C5lbkq0TN66eUOu
 +/1+ztusbFAZgB3LgNa0APPlAeYp5tW9xsU60d3yHXbB+BLqI1fJu6ZxLZWXPD6yu6Qv
 rwOMc5Pdl8/Z6g8+78yHtHpyscI4vqCkQDmBihW84JYQDhtwv2ASTJKUkf4s/ckX182S
 Kz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797397755; x=1798002555;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eZN1XQ3/kynG8uTrqSrZYi7L4afGiBrgqLRuwzkIfD8=;
 b=XwAMNgL/ktSTumjyc28bAl3sWuWsNpmMCnkwC4vyOqcP54uQ9cziiPdN3n3T7tdjEW
 Q5/lvpTRK2DAJTa1k5Z75ldca8cZRKVoc+n1nAvW99tpJ+yAI4mhF2YiC+siI+QRzBDV
 AgKKA0l6NxcAXdoq26MDx2PDTXAKOn0lsk6Bj9pyYbCL1UR0m9y0vPjBapcpLhxs2Uck
 5bmxMAVFDDaUPjNTZxzGrcZEWYVeTUVcXOSCRFNWyvkkFDd1moiZiKYLNADw6FruUluK
 VrQ/xLed4Y14qDvxgf9/urWFP1odTHCSOjRIdj5aSND5EMbnsSY81d0k/N4RTlNXzMJf
 Qk4w==
X-Forwarded-Encrypted: i=1;
 AL+hErFuJlP4SoQQEk5xnXqyXMF0JEt3FGwJRiZVms7qZF9Op4rgJBzgW13N+71zjaFj4UXA9mJHIjZoQec=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGuMpRDEUrSx7Sih4Xn4QFFHC2R+zIe0uvVuV5XpCV+iZe4xqD2
 U2nDHq/GXXABZNJwt/15d7M28eiBKdLl275TzKwckZFIVwF+xxB6r8DL
X-Gm-Gg: AZFdTZek2D2PsCGHrdO1wwqit9xMwasVYc0qHMDIoBUPXvwgv01qXmmS87WMe/6PfFP
 yraFkbmIFZ+HR8RGdXRzKHy3oEUnHnrtjTx8+q8IQGSwaxN4UrMxknxphLdX+KLxY4SFRPaUYZi
 R4rTyjoVoALuIsf6KjheyWlvG8R8GtRPaOrmTSkETmREce0w4QIGl4NyhGyeHJGazxfCmiZyX8I
 S4AdEgYXAw1L0jb2nUObFYtpiAZi7oFE5BpYFqPj8qy2k/dDTvle7/S+H0GrHts8w1FIVNNcoeE
 4VNYInVUvNBYR/FWsQgcwPBp7XYCEU5ZyUURvokfe1iLSRQbnkurQy+n8B7Jo4Cd7SfMV9d1gMZ
 BtTsEmPcvn0aX5DXkX2D1RPrXXsznmgsMVGO4Rv53i43vAq5l4BAF01SZLN9gW2uLnLYhPMMNdm
 5un36htwrARA87OhqJoluYCkau3drBfvDIMS0OvBBFaM+Y829J0++ruwPMh40JJgINAW2xbj6aS
 8bTe1DzKb0LZZ4wwakFW3f9GdEnpAEI/xMcl63x5OHyXWt6hIxW2GAxs1n6y3cZmK7iGqsqrQZm
 26WteUDKbKdNpIFowTHxQrG2k/+d9ae4NaOmfgZnA5ExgDi/fCBCrT+HkuzivQlZR47Wn0ePbrh
 kghXM53Y2jZ5Q8zg+bzHQw8LOjpgcuWkkhzt7I4okSSj41X6q8g==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id
 5a478bee46e88-38a57a837b4mr1326516eec.4.1797397754516; 
 Tue, 15 Dec 2026 21:09:14 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee?
 ([2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm9297213eec.7.2026.12.15.21.09.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 21:09:13 -0800 (PST)
Message-ID: <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
Date: Tue, 15 Dec 2026 22:09:12 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
 <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com> <ayHAwJlPR6_obiKC@Oarora>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <ayHAwJlPR6_obiKC@Oarora>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the quick reply! Could you point me to the series you mean?

On 12/15/2026 3:45 PM, Oarora Etimis wrote:
> We already have a similar series in the review queue --thank for your contribution!

