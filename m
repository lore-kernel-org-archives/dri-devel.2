Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D663606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=acDcWUUQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0DB510E7F6;
	Fri, 18 Dec 2026 19:17:35 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1DD810E7E2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:29 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-55fc7e8596fso27142121cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621449; cv=none;
 d=google.com; s=arc-20260327;
 b=az9F2/qmG24POo4STGTNKEaMTaNlbP596hHbukIYMqokN7IzxBD5jdoSPOcO+KmV3U
 e4OEnI7c6+2s6TRExF1g7Kls84dg40EnV4zz2pAQZpYdr8uEtTUD2cbrr7SYHr7JElia
 GPO7/byPhQ4dA+N37dlgxZV6N5MuXezSajIoDq4HEAapqSujN4BjtJMEjbL41Xd/+bwd
 mNTcOm2/MhFkYJYjvQPjGfWlY2WmeTAtzUYIHLIEC9KP2Jz7cs7pWR0oeJswkBz6YdCV
 yhwRF6GGb/XAHXkvz27Sxoi+jt+ln5Vw3cZ/9rkuHYU7QomI/WGDSpAh/3vyCOqGox+a
 aoLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
 fh=oV5JXVyh4g/7bwR11xpWVpFMm0pIrQNBTbzbNHKtuhY=;
 b=sid0NbPWeLzQM0CSGRzd7YUjx3FyrjDx4c3DgV/v1nTK8z/RY/oTA3ySbXOep4oZN8
 pRB51yG9qAe1Yex78GTcTj/0HS2y1zG39J2GGlaZsOUKwx06Vh0sXl4YJKWUaywrGw9X
 bcOUJMiF2I8D+Q/sV5FTpItJEQaAarmOE6bPvxXNNJJjQjG7tvYN8uKFhJrA9g5wqU6g
 a1XYw70NTA/mYg4cozfdgNEsdB5OPQJWhz1DDJq/VGbMxVM3/JQ8EkK36KInuN4XWKNH
 zkQCrbgW7dXAO4QxCpiM88jO+4MeUAEHm4jLj7imDlItnWUN7occLgIHpgW2nU37/8xQ
 AOGw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621449; x=1798226249;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
 b=acDcWUUQXDBQqwlyORTweyhhRpgS8F6By1KJj2NJiq8jZv5aq5ZXuqS7hVJk7L7I/o
 opsvPxpNl+QDBOsrIBUxLZcL0cyVey4XL8Xm0qlMsBME1m2jIRpm1Bl+6LCPcu6VIriu
 aO3+nyLkVgJlIddMIPi/lLU7maGbQkX8+Mq+Bm9GjG8DuVAEyK0RrtVGoPVYHQS/amZm
 P7Jibm3q1KNP0tyR4fsXVyFwWNoZEMYXk7rp2CY671rno+BmMv0IcNO64ZTDHcO8cGu/
 q0ciNoFLyQ05z0cZBinKaNdrpqcCQHDKKWIOE9FYMdNhG6gLJfHeK10qz/axB2ZHT325
 0HnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621449; x=1798226249;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
 b=OgZbPhxBeik8O/JQhozJQvN1tUK1jEF6eLXmDfm23RiaWvA0cc8L8r9JnXce1EdqGX
 j6hG9h5/Tk/NMIHeJZPCz8oMtEUn0CNcxeuntOnjIhzoh3xd5p7GTF3hGW7UNHv7SDPA
 YB2Gif4m6N0VlnhVWhFvxB1ztkeT0RrizghrIhixyXLyyGc76UN3at44d8eK0TjVP2E0
 BzhHxAwUrWVupS+mvyb7bwMzRHZLXNI7tDxRLIVf+qNmJGZjkkUyxGqT7pzTwNVOscDA
 nsv+qMzLk8lKz/lNE4lSaTKDJvS4PVfwbP0Pw9AZ9hmNi1v1L9+f9xKSxdKbEsGjF2CB
 BfBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHK4gv2DIS4XcnQ2bVYt+ScCMp1X6TUqvVzaxmA0JlpU74Qw75c5BC+gxFXjhU3DkabUgNVASzDp/U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHuVqAB/YJnoWr2LSK/mw+HGCj+yBJL02uzzSuQf279q/5nMm1D
 5GnFJdD+paEtRZekmsocnGvefUXDth++3Ntygrws6mbpoe3EJ6Jf8v9Y1YgKS7EREOBztBDpKDA
 CchCIBGIUTAz86a543avcwJwjBaaR1GnjlTMdVwyz
X-Gm-Gg: AZFdTZcdRpZct5FhE1a5pwtbW9AX6EoR7ep/mc9fBXPfLUlQBVRHDuWq+Z9sfQjiVBd
 KBiLGdAVzyF0pVCNwH7I0HqsXDTzVvmeaoIkmf71ynKuL8/vdRdQUd2U1Xcc9Fq4AcuvykqQ9mK
 /kZzgUn4jhZGqYU/Vu2tQYZfwOoP1+oUYlW2voxQNjF4P/13VMistyg8tVdcFgedSe2+fHmzO7I
 uIWdcNoJBTKp2enbXpOpwicGMZi5gTWyBMWqK57p4KjoHrPNogDb4yVPlub1bs8F6bEAAGcKKLx
 fTMoJCYmABzn4zJ17k3ol65tnOHDUbzstWVB4cmohHwTVmRWAuqD57AlNgGmqs0NI3yw2ZNzRYy
 S1k96suxPknr1pm15KCQ8wBVbkqaOxFch7Utnu+oN122nfsI2YXhXs9J9Sj9zDVsvt5a1KG6zIN
 h7ELoPwhSusQ==
X-Received: by 2002:a05:622a:a8cc:20b0:560:4203:6abb with SMTP id
 d75a77b69052e-56050b3395cmr88670411cf.55.1797621448205; Fri, 18 Dec 2026
 11:17:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:27 -0800
In-Reply-To: <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:27 -0800
X-Gm-Features: Aa3M54qimsvfPftNhgZyhKrRQYmrw0NB1pgRmKubMRtEnYMM6wMKi25gMNiYD3o
Message-ID: <CAC0gqY48em9J5-5O=_crfCx8R5sHbZtosw52koWeMW+ERgZfAA@mail.gmail.com>
Subject: Re: [PATCH v8 25/42] drm/vkms: Properly render plane using their zpos
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:14 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
> 		WARN_ON(!plane_state);

If that WARN_ON(!plane_state) ever fires, execution continues and the
second loop dereferences `plane_state->visible`.

> 		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);

Turning `WARN_ON(!plane_state)` into an early `-EINVAL` return and bounds
checking `plane_state->normalized_zpos < vkms_state->num_active_planes`
before indexing `active_planes[]` prevents any NULL dereference or
out-of-bounds write if an invariant is ever broken. Otherwise the
normalize_zpos wiring and NULL checks in vkms_composer.c look good.

Thanks,
Mark
