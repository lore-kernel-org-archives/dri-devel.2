Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpXEXqYn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 652A310E570;
	Wed, 23 Dec 2026 18:24:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9C2710E570
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:24:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C89CD618F1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4971F00AE9
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798050265;
 bh=NvT2WH5QlFoIzti/cWJB1NeNffvIE+bcUumWae6YP84=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=fpXEXqYnx3he3LBTevCaxRH62rgl2sZnaFLiXAeKTHXFwgrj9HaNHWrTSClUE5O2A
 J/Aj3cQa7LPqDqhxvIUtBERnXxSHp+VSPbZ3OjmM7ksSO+neyrG9RJec3m+nXFPWX4
 NX38u6zlahSXK/eoaOdNU/nmYsXFkpMHfZRON+n4poLTMkVY6n0V7pHTvpddEo25lp
 gftlHXsHH+Y31DGXlGdFzAvM53W+9CTdnQXc+2xGvO9lGd3djpysnyg/TGehMQKl2V
 CXlqaIqV7TFaupGZs1odojMCIyBM57EKFK1AlINf6Jos3TbaogRdgvxPht5F2gEkNY
 /AHPYd4MtRXxw==
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c5c37147b6so829477e87.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:24:25 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHyslzYL/kKuvJFNoPmCve4f1O+FTflY67s8nL5LOXu+fhX+vVqw9pB1g+/Pp6B3I9IfcbGBE4LLgo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUwYSLNuqhjYFeeu20gKmH3s7P25jfeEj5X6WqoomECg4mLxPU
 br/LgBQCiBnG8zFxLQhXGwZQX6LGM3k2prv6ELIPpgWN1/5LCKe69AHLIRngxB614Af0SPNDTyM
 zZNEeoI5bUDYGnlsQHJ1ea4BDWT7wIxM=
X-Received: by 2002:a05:6512:3a8e:b0:5c5:83c4:74d1 with SMTP id
 2adb3069b0e04-5c5a401378fmr2320427e87.63.1798050263861; Wed, 23 Dec 2026
 10:24:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 19:24:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQUNWhSDm0b_Tsv_8PlKHiAzkpSJ2gwjOTBu-PN7STtCUpgzfdgrNWNj8
Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] New DRM accel driver for Texas Instruments' C7x
 DSPs
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Arnd Bergmann <arnd@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>,
 Randolph Sapp <rs@ti.com>, 
 Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>,
 Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>,
 Tero Kristo <kristo@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>,
 Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
 linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomeu,

I have just one high-level question:

Is there a compelling reason why this driver has a custom ring
buffer and isn't just reusing VirtIO:s ring buffer?
<linux/virtio_ring.h>?

I recently experimented with a DSP and to use it for offload
with mainline kernels settled on VirtIO rings+rpmsg for an accelerator
without its own operating system, to download and execute
firmware with very fast datapath.

VirtIO is originally for virtualization, but Arnd Bergmann pointed out
to me that it is actually great also for accelerators, i.e. anything
using shared memory transport. Also I think the original OMAP4
remoteproc/rpmsg is using it extensively.

I can provide more details if you need.

Yours,
Linus Walleij
