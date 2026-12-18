Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D506606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGE0W0tQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9CBD113A0D;
	Fri, 18 Dec 2026 19:16:44 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6192D113A0B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:33 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-5430f70c827so23589561cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621392; cv=none;
 d=google.com; s=arc-20260327;
 b=jxuU0dBC/QaMB2dgCSO4TstOBcml4pRUaluKPxECcU653doAssBuzsR+LBGVK0Tt95
 JjV4xwdyOoViX5Xr4KCb/0xPZlB5PAsfl+vONvyPmT0MHKIExIpJReR2skx/uXNXLq7V
 TqSOj5/U/s+TbCP9jwXbmF3Yeg4hNFhHyjxqsrkLFykkBupmVKOkgJ3l9do3B9Pt3O9r
 /BqIoIfCAf8rcEsOb2RXqkmK5cI+oKpZ0s0S6ser92RFoibzpS+0QXrspJv4N21KXLPp
 QWcvscW3AsELW4Oli+J4hX/F/qRpdYyGNCRBqww2fklzM+my1Iv1/Oc9vVs3K71oJZUS
 6yww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
 fh=9mpV53GlJajg3FIvZpMu9z6ckpojxDfjVnypWCTX6AI=;
 b=sDQaCCQRjmKUHnXn2KDmcGB/z/cat51760jkvVk5PmWhYkfPtYnpl20erl/KjvWjnH
 69nzvdtdkOhS1yB22J+cE3I3LjBsIwt8V0jJrcplIP4sJIluUW5e7qYmxFS7ei3eoEIq
 g1W0b8NL8EfP3+BhzJNHkm7LIbmBh1aYIwtZ9fY2meo1qyV4khAr7WTeaYW4pJCMTfRV
 IZar+WqQdcyxh225rXbIQ5UDsfpS9kIreenQR33rAqfxG/lw9Wi4JLZvek9b72V2pe+X
 FcKc3Bb7RuVIxIB5297XQU4o5w8DAZT1mf9c6uN6o6ZV3uihJHUC+108s6fffCachCI2
 De+A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621392; x=1798226192;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
 b=TGE0W0tQgZYGdteveUpnLG2y4uwiSSrO0/Lz0FSdjo+wBWjX5duurEMtJrfn0rAxli
 /xK58WM7akvPiDTa2oW1sBl/kQM5bsRCJdVVcP2OoAXdAyrX7iwh/NIeNAFQy4cZdrdd
 SRYP8rbSZ11zD0xNZR2eqQUmZ6/JGjUSj0MmHGKQQcrV78JNGfF8tAXcoXcJTP/1LfUt
 U6H8sVh9sbK24vyJH8hzyqbqnNLH4bleXvFNLD97uaAtdZWWrjn+x/9rnINMADbqiihd
 eBTVpT3vLX3XBJ8+x418gQD6jBS12N+Bb3BK614biiAINRkyNLczCkKdIc7mev6woeZ4
 x7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621392; x=1798226192;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
 b=2IA/8v8u2jzF7mF6KNRKPoPIIEndFIzZwwW/AGZyTZWLhA0v8Vsfzq7K77rfkQ/Q8o
 19SJFr12LUCtt1reTXFzmaEkDppk6da8EZo3LWM4aM1TffXyeajHPRY70rOBJOO1Lcfl
 n8EGPpljY28TqGrtFeGmIcNetcx3xVd5RVzn7LUMEUrFhn/7vjW7zaz0E4v5+wu7l80W
 z1trA7GARI1FcnMC1+2o6TbHBN36uMbf/kn/bH7rGGW/JJlmimeMoA+4KP2gdxXQc9UU
 9EjcTpdyNOivbeY3HdmlVMD1GOFtJ31KlcjbRm5Z8mXjdKgp2OQ53h5wqEA1HcA/tuWx
 avrg==
X-Forwarded-Encrypted: i=1;
 AL+hErFxvdihxHY0Qn8+yRbyGJhXxNdVICTSAXeztj3bdn1qBRGUU0I4WTo6d3dzhw/+C6xk7u2ebMIhdDk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGR5JZuyRw60RVfcgLT1rTstA1yJORPLKyzm7+9LyMUHNzSlR8
 nOay3G52joroTJan7pYGqSgERQEaDY34KSHCQZGAIXX2x1g52flrgaSyW8XjUpVgdLXzoajdlBl
 l8kuUO+hphD9ux2xQC+Rx5jHKQ8LumSTNOOVmMln9
X-Gm-Gg: AZFdTZdfPfoRdwlpiYwlNjKjHb8w8s+awhyML+wIaj4aU7CFms2XWL6NfDte82VMTYf
 sehYcuPnO5Ra8hHO6gCZysDjdpQucFDEU6yP9qGt/nHXOyP8FBFlmMje/ITDdCmUWK/xRn6fnH3
 NpgCwi/uXc3wu2O7jGfvKVc1oQIiWznUaZLJBhvjBGOITXdXYt0rrAE5d5hw/zDHfyIXGzgJsk9
 LYLXluQXGG+03l/iaZ5MPhRyTpo+RZHt0Jw7UqZ4XY4iNsLdv8kSCKmw3+YTyUT1XN3j/TZr085
 7jyi4geFXIS6hKT9Xx8hc7KfO0ISmZtNkcNR9K1PHenBz2nso8l2LYr9l0RJb/fnXZe0yP1kn+4
 rOAHKLjw7B8K7tJiObpyfUxtcjOtGxZQGf8du/bdZPoGOpT7/e6aIlH48LNlzKn1zSAht802Xek
 3RSuoLiBX9QLt00BCUrhlOdaEqUK1kXJw=
X-Received: by 2002:ac8:6904:0:b0:560:24a8:e14a with SMTP id
 d75a77b69052e-56050aa18a1mr94321481cf.27.1797621391686; Fri, 18 Dec 2026
 11:16:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:30 -0800
X-Gm-Features: Aa3M54pbKcRoJ_FY57vpBb4UkwdxiIi-69aoPRzz7-5x-LFpZxy-hlrl3dR_i-A
Message-ID: <CAC0gqY6FA7cg3pgOEOpPjF1O08gMjd37B9Y3+jStMGspuJrVfg@mail.gmail.com>
Subject: Re: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0
 for debug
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
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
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

On Fri, Dec 18, 2026 at 19:28:03 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for debug

After rebase, vkms_config.c already uses str_enabled_disabled(), so this
patch only adds `#include <linux/string_choices.h>`. Could you retitle it
to reflect adding the missing header include, or squash it?

Thanks,
Mark
