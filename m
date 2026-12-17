Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B454E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OfO0DKvR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 264E91131B1;
	Thu, 17 Dec 2026 15:40:17 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 752191131C4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:40:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6C5451A1AFD;
 Thu, 17 Dec 2026 15:40:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3E4E3604ED;
 Thu, 17 Dec 2026 15:40:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F347B103C1C62; Thu, 17 Dec 2026 16:40:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797522008; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=GsQ19MoKmRsNYz6WnIvqR0cyoCrs8zVOl7zuqJDVI0M=;
 b=OfO0DKvRic52LtMUud5N2ACbk2CTrmU64srW4nuNCLVNI9wHzNNFkBO0xub6pqx4DmgG/7
 H+LaYX7ZWC6JSMMW9GsATk1X1e+dQ0D+q9I5JXknfNC5lPD70a8mKOM90b2xfcl1aQ43bN
 C0+CRi9Hu95IbH1BI2DN7QT2wc99ZkdYTrb7hsVCkv3Hu9JGnCam3mYYY5G+uwk0KFJ39M
 KSPiyte1P8lYCAAoEXcW+2w4oDhlyLQtYQMvc8BI6+0k34tA2KiNCd1dPavn2J+8QsChQn
 e68GZMovcI6EEK9cwlJXSNTCnuF6DU2NPy2dmRSXDUF6e/Eoofh9xoAOlYbTSg==
Message-ID: <1a35769c-c31c-4b94-882d-5d03bc2e8c56@bootlin.com>
Date: Thu, 17 Dec 2026 16:39:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 00/10] Move DRM helpers out of i915 driver
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, Sean Paul <seanpaul@google.com>,
 Manasi Navare <navaremanasi@google.com>,
 Drew Davenport <ddavenport@google.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
References: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/26 15:01, Kory Maincent wrote:
> This series moves several helpers from the i915 driver into the DRM
> core helpers.
> 
> These helpers were first sent as a preparation for new DRM features in
> the following patch series:
> https://patch.msgid.link/20261022-feat_link_cap-v4-0-a4f3f6e8cad9@bootlin.com
> 
> However, as these features will take time to be discussed and accepted,
> the preparation patches have been advised to be sent independently of
> the original series.

Jani, you asked me to sent this preparation series standalone.
Is it ok for you to have only one user (i915) of these new helpers for now?
It is standard, so I think, it should belong to DRM core but I still ask 
for confirmation.

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

