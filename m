Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46910606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+7DzKM3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A94E210EA9F;
	Wed,  2 Dec 2026 14:30:42 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 957F510EA9F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b32daac9d7so75032817b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
 d=google.com; s=arc-20260327;
 b=QexCPWwBmjfwAKGiaLOXBnELxRaCZzCpPzU+Dc7Gr/LZ0OYHHb8tuJXqH5Wnt7qcYT
 CCvdyb1dQaSiH/oZlDKQj3OZf9E/C3IFRdrEQ1STwbkaKP/RjOlQZV8N55a5ZzSFXRWS
 08gZlhHPTBc2W9P69/9NBWeGZjDA1pv7aMsW/RJmpGtwFPbVVc8qtLc9GLS5CKxWTC/A
 dWURheqv6RNAq6a6gIohA0+viLZkKh2Kf9gB3DwGFSAuFPxFRFfSs4yJfRnH2MbQgyWJ
 7giiSmPnsqM/kOvA+wyM9UvkPiuNm9bhmG+vMq2cQb08eNvwqqVGk3baA5f+O1gx8P/V
 gRXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
 fh=1sZjigVqVsQqZs2AN8srq2WmiSiD7wAxbwnXuz6wR1I=;
 b=X9v1Ujb0l5oVDmRjhxGZq2xr/uARL1k96SQ+XexMsrvlfhit9468OBSvBLTP78LMaz
 I1c3bvWZAjmFq81je23c1EGaPATox0RCuGU3OqGP0luFGOyJDRKFlIttLQHUlR69bK2l
 MVV9S00CnX/qrWTwcztPLJVu2Kigo3ebH3bPtEwswptu30xyNjW93EoubmpDJf5Y50m8
 1BPSNI9UAGNc5xQd0GQhnBFleNk6j8UVML3SoiUIfLuWkAkszgBZqq9F+SOSmoNJqjWc
 WreAYHDIOjlDxMsO8+2ih9KAfzRv+lQh+kzNkZ+YrV588IxdPg9lG5SFcLsoUdEN3F+O
 kY3Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
 b=g+7DzKM3FrfKmUprHzNslHEf35/DXazAnOJ4v0pdTTg4EMjtm5MLORSYbI3iQs+DuB
 M6tPeLUOBjufwn5WcjPdu39g6PpmWo4o2AGoqSMfThK7BJC+b9AxEJTPgMlNvHFEZooW
 LmIebUVhigvx7CzAgNDraZpJd3YxjJz69HROVHzHiux4Xtsyd+PnaH8yms33FeYnvq3S
 AzuuQ4XWCWD9kjTqHOf0fXN8aFO7t8vu699Io6/jgoi0r8mFvJ7ewxV3TGqLXOfJKzrr
 I2kKmfGlBob+7VfigDgPLKZ/TzEE/ctnVPUHqKfKrNm3uQNVSB9U2JAhn/TzQm3dp9va
 HOmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796221835; x=1796826635;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
 b=2KQeA2r02pdu0wloff68BpW7ESbv8Bf2FPhG1/6E4lhBLQmI0lEtxJLbN2yGpZktUq
 ju7ZXRkROLPqItDQO2D5L6KJfOCQv7lPgzTcqurpVwWAYtEeC/t1ZNvjB+j2jvPKqVmL
 sqfrk6CJXqnOIhm39FSUnMqtss9zU8WBU6d8Jhunyc+Mh6yoOz/FF97fraGEzQDUZ50j
 33yKQRJCDVirlb8VgeDaq+NvzeDMJSvJJ07aValK4JMFztIYn6c1iF3dFAPT8YZ1tCu5
 NbDeRbusP/3XKjAV5uaS23iVi3a2/Fa+PaTIb47J/HPP0jS7Q5MTTWLiP1tGyE6oI38c
 hLAg==
X-Forwarded-Encrypted: i=1;
 AL+hErGGWvKfopAjdOEjz8jAggb7HiSRGh2/5HUjPVe6lJ1UlhUxjEhyRfxxkA2S3sutdL/qe7rybF8FTD0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8taBZEdT0av0ZWHGnFDwLmGMN6pHadmm5sfxFsBwjY7l7FtBBs
 hWijaYdvWLC9pVVX9jI/x9FNGarHr7IhCERCHoud2WiKV+b/5cw96kedIkewKFdx/AOKkjP+s38
 CBXkBQIEK+3EmFqs1+Zv43D3G//qtUtU=
X-Gm-Gg: AZFdTZdCH4JtPheMd+IubxyB08I6nsY/tLT5iO7H2DsDBH5EgFbMG9/vDISTkHhZgnA
 Z6v5+mi2IMSRd2l06lBF+3ut07+gelDME0mtwkNmCky316o2F+KIl0YFFsAD8Z8jJAf1lyRXr8U
 GtIIhP8CLRDI9mnQ4FFC0dzuLN/XA8hwLVF8JMDkdXPci0jUTP8zYCivhqr/HVYIJEzGdQx+ZWp
 vzl0qsi85ln1epfutaYfT+RmHjvl8Eerid8r1a5UD1h6ywtHMEasChd2/OvFlE1Oea26joA/mRb
 7EAfrWDHr4DUzCI+EXBR/RyCUJ1RZ7sq1nKPtlYMpiSqQSXcfjezZNbVLFCEqxp/6pCf9OgIsAe
 1jdJCDfbDlS0wl2VgGOcMepjB0eoT6odhxeQk+Io=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
 <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and
 submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
