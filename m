Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230F7606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp2eOEgR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F3B610E382;
	Fri, 11 Dec 2026 02:34:14 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A590210E382
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:34:08 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-68048ac7992so446233d50.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796956447; cv=none;
 d=google.com; s=arc-20260327;
 b=GGhny6zTLeQt1yroegm+7oQVRAXxdZVsEkQuYNXJoqBtJ2kiWSpAcI+/sZHdG6SIxs
 f84C9K+04QN2IMC8E8XqCklsz5/GWsFeIPFT1WkfFgfEhbgGkwd70qExX4ajJn23l4M2
 9NnSTH0DpTtYtfBH8qUlLWedPJ2pPrue19qe0Wx8EnrYSE4sRNibm3m9dv2AcYYLfGQB
 lrY6eEryEoNadfHtJe6Rb93pNBBFz/Jmr8UaHrElPSZolgPONctNx+1WvFfynXMw2igW
 buNFcMnQmOH7CKOBbO1oWx2b+7UrzCRGKDwPDZSYwWShBfis1dHJ7EQmPtSmebrcFE0N
 2znw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
 fh=ZB2NtwstYDYHv/J6uRQFdM3IlWXpBa6dZk9RSPs72mg=;
 b=a9kYpQvEOW79EnANNWAiNiXn2m7sPjoYrscNuMfxK9G2VVrwzmGNObTERbBJ5YPxZ3
 J/1ihmpFzF/VE4W4JwjcO1N3HvA73hw+4vefHNg22pOgWgqyN991/CpeypaohYQApd4k
 v9enXHXSfgnFN2FCDwwJxONwknSvYOZKp4+U/rBDCmh5jrcvxhs9nIl3NslZxPfZycQx
 USUO32rynkzvdrGE3cOrPDzmpWmJVc6Ap9KD2Wu+nfDAEito+Uxc0SwbwAZtglL9TsvA
 heuqr8ZCbaYEeZDqU5UjJoWbZ04dJbBohbn8kzwxFwbUZ8JxOnvW/rUq7OkuJHCAtKo8
 Bh7Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796956447; x=1797561247; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
 b=cp2eOEgR+lfG3DJlvlQ0b3S0AXU3Hx/MF95lCHIEdoUlu0tNpkcCQbombM5RNWwyht
 59LkWZBsMoiNDHZWE3K9N2PzC9uoAaT85hsEByFYWnDcFGcYydNd0W0eBVT1inmr+3Al
 3ftyzK4TNq9+wj5rkeFQijW5iCt4QFuXt/H+nyU2WkcZ+buCZvw6MnZn8OoFLMRRg9uh
 BeDbyjgRSQObceZEhGw90w5h4kWP26txh6m5p0bfXriabzErW1lre5sAjfLUMQ7WAXS9
 XFL+NOHiQqEpZiRSCVyeCk+M/29aLc6BPgxjRMJpMxnUROXoAp/g+VROPlIjy+pEprR0
 30MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796956447; x=1797561247;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
 b=LTbwhpcZkVrHbR0d75VuNhPBesI2cOmJqUMWGM3YQ8GJmfsDddKt9H2P+cjX7pJHyd
 uq1q1/sfS0ah2pvuEZguYnldCAu754LdWSl45imASEmGz3MEhHEsNQjrRoeSzuAWpEn+
 KlQm3ByoKTIJLgsF9Aph1BcxFfJDdl9xmEXtPSVgcoLsZGN2wP06XdhjWNMIaH4xpMFo
 Jt7Rvh+ReE1P66jtEuDeZtWimtlBUVpib/hN1XMmVyqiRSDQaFbaYjEobx+Deurj7yQk
 yhH8aFCdgNw8hC6F9N9U+NR0DGLvXI1RZ6zp3lByzaLCyD/BGerY9rKXS3gm0vHuvIs1
 yV1w==
X-Forwarded-Encrypted: i=1;
 AL+hErH5F6GDnVOcGlorquC6AmLjWBjR96TFOe9Ao2xNGL4yocPLMguYcUerRwmmlV5E6gEolW+RuzxfZvk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9lJ9ezcYItw4eG2SAdzJcp4el+roq1eZ9MKi0PfuuqyiiSHq5Y
 9N4Nu544BxUKWMqGQKTTi8I+d/SZliV+D5pLnFDEUGWPmsXZELJlhu0m713V/vF7DZdCICWG8db
 8pD3lX5E9sauXuYF6NX+tvIBghhSJRX4=
X-Gm-Gg: AZFdTZe6G567Jt9C3B5F6U7ev53tBdbudAO1v/kFQKGaOscGd/WaeqB8jDMwCEaDeBo
 HO4iHXhI/q1PzPT7S05LtTjgAfeAEOrlW/1xN85OgSfDFTQGK3B9/dhwgBzunGoskNIYwn8qhXv
 MoOu87dAk3SL5F6yffzs4hnGeZMvU5tQTLrUkxVo67I5bsYtdjkZ4Wz47jxe5AaG5OEwHFTnsph
 YW3ZYlxJvc5tL69BXvxffj6kk06L/F+rdUl38FBGLF2Mw1yoor5qnubTUBgrrqkA13EkD/9uLe4
 TAZ4s5MLTNZUf2bE9LMqUC+3H4ahhg7sxyHDasEepOcT6n3JUkWqSj08g5/sFkMBpkm5ItUS3J3
 nowefnGm3Y0uwdRo76qzWHYG2wSUHrSjf4AqZ7A==
X-Received: by 2002:a05:690e:1913:b0:67d:99fc:2e27 with SMTP id
 956f58d0204a3-6805009584dmr740767d50.40.1796956447437; Thu, 10 Dec 2026
 18:34:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com>
 <4b40967e490164aae89911c15208a4b90fa77fca.camel@imgtec.com>
In-Reply-To: <4b40967e490164aae89911c15208a4b90fa77fca.camel@imgtec.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Fri, 11 Dec 2026 11:33:56 +0900
X-Gm-Features: Aa3M54ovDUbwwshFpxtIlEjgcCy0USierFr3HBe_hbYCfZ01Hx0WArIy1EQ7FIw
Message-ID: <CAKbEznsyk=i3ge10i9dw-mtyszwqHEFBVCgd1hQPgFtrwTk9BQ@mail.gmail.com>
Subject: Re: [PATCH] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
 "tzimmermann@suse.de" <tzimmermann@suse.de>, 
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>, 
 "opensource@mtcoster.net" <opensource@mtcoster.net>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>, 
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
 "mripard@kernel.org" <mripard@kernel.org>,
 Brendan King <Brendan.King@imgtec.com>, 
 Alexandru Dadu <alexandru.dadu@imgtec.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 10, 2026 at 9:27=E2=80=AFPM Alessio Belle <Alessio.Belle@imgtec=
.com> wrote:
>
> Could you manually free the VA as suggested by Sashiko (essentially what =
the
> second half of pvr_vm_gpuva_unmap() does) if this fails? Leaving the WARN=
_ON is
> good.

Sure, I'll do that.

> The missed unmapping still needs fixing (not just here) - that can be don=
e
> separately.

Yes, I had left the missed unmapping as is, since fixing it requires
restructuring the unmap path so that it cannot fail.

As you suggested, freeing only the software resources (the VA and its
GEM reference) on failure looks good for now.
I'll note the PTE cleanup in a TODO comment.

Since this only adds to the error path and doesn't change the
structure, I'll keep Alexandru's R-b.

--=20
Thanks,
Gyeyoung
