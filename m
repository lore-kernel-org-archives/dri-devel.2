Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C0560A5BE1
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHivxCJ+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B93810EE93;
	Wed, 16 Dec 2026 20:32:47 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16AC310EA60
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:32:41 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b335eeb340so25516967b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453160; cv=none;
 d=google.com; s=arc-20260327;
 b=NZ9uHnnw6WqHF2cJS04kwWJXU2iTYlTMdsbSkHthoj2xbfbTNbxfOJC1LvZWztnCvg
 UfsEQ4g4bhmRltof7ei1Z6XtSTwrfAm2uCF2ZOkYphDnpX5K8aOuYnvqthHMIT/Zj3b9
 MDEY+VANW4iMVWzWFmpJHGYOPbmw2I+ZBFVwRGTDcNpCaV6rywxirw9W50vUHMlIsdOx
 FWDXyqTM1sf5qyw4pUW8SN5btHGspMSSBWDFAplSLm7/RjPkFlJfSIyevZ2lAwpAv5Mf
 /eIKKoLf+u0F/AolSA8M8JlyFkdsadne0sq2gP47tZW6DHewgst84KXUWaELk3TkyDBu
 OZKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=q2MKg/TDH5HTgGvO+iOLtire0fw+wsXJse7PTAvu0SS4qU0oL9R+yPZe3wXxt1s75i
 /JT9cjMH/gbSXEJAsUrIbLbhUH1ojBJQ0DTEnxBSmJ8q6teDkRTQHKfokTpp6yIXs5hi
 IDU/vwoLkBNgT3DEbVy4WSUFv0uiML2PEDX0SwoC/T47+krj6RI5v/lEuvwoWmnD28lL
 KzRIV0PWaltu3TMCQq68W4CYERE9crGirdKKw+P2ow/At10iXGRvc7DmScr5XpYc82GI
 fT9NZ0GazScjWlrgLqi0MhTWW+5QgEiGDfEuoo5k9/ZIRuWl+cGKHGRVoGPBxF2kr8Pc
 Mhww==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797453160; x=1798057960; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
 b=FHivxCJ+0WYQtCnwhPvZVY0k+NUI0ZHPbCIklEtxRogV3qhzVXki8sGpQaLTLVOyAo
 hpyPdo4LxUwM3ZDcuxfaBm2LHeZqL/h2uGM0hXVhXGqrRpwc2UJzEInTo81Fg1F49DHg
 9TH8vdXvhBLTq53voErsmS3mol6pDodJoKAqOOimMoCPBVy8uqZCUcqy9SXKqoJjzGYH
 VuNGAT+Z0u9FZJqjxLHvhEFfhEHNuE7efA0dI0jsKzucqo7J0KBkJ2WP2w4Oq+UDKjHj
 XctuvaHXUBS3mb5QioVWfRqECv9bbOt8E/aNVqd/pKoL7fjg51EjokwQUXK8d1j9DrmO
 ajWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453160; x=1798057960;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
 b=f8kGtv+gLBntQa7J++v5xWaUGWPXZ15rOF1GYhFpiwj/8BHmNQwpGY/YgRKnFbb8LP
 ZyJeCV3lqEJz/bbaPBxf59EmDo7dvBS42uH4NbtooxqKXXw6lmo6gdWp5c1zcx5yxEFq
 LO9WAJ1XeDwolXgvigIMsy3TqVjm/SmRcI+UTDTzq7vR4LKDZoZEg4NvPmDxJmnaAdlh
 J/CLKauTG4k/tkOeyUygvdqhKpK8s9rQqvgOj9CBlvfnrCln0rbECCD44Qvjg4wjoNDL
 QDT0s6++THS7olpLgKPPp8/qWvoFAKPkwTMv791Mf78xYK3HLjAdkFg4QZ8E0ORuTA+c
 O0Bg==
X-Gm-Message-State: AB4q+uHL4AHq5wXI4pbELvVlCdXE7E57+XNgKs7MiUW3XxmCWP5Zf7Q2
 9HiH3t2+Fh+qqMcAZjdIPEiA36BGU0BbFMCGy9mmakzcNh3ocTBzaNIPwkN5li5hKl+sa/HqF5i
 DFSKRxi6XXY5kv21bwaAsh42FsFEMaJCDnK2eLrI=
X-Gm-Gg: AZFdTZdTF+wZCm4rshInlbxT8JVn23zmNkui1AZwbAomBYNxopoyNmuyCQw/9ejh8gR
 AYJdzL3fjJgfT7wPYjKwcMz55bWSaHcB3/qIZUwCDyCgoXQJFfMbEoMAWFsGKxxN4jpRWASeOmt
 yncWybmFnuG95Nyi8LbW04535IjiZIcqaLrmOS+3iUBkv2G0JY7WULkNeih1i7ppE7bY/gLBgRl
 kz2nvKOHuNTH/tE+O631daTgs6CFwaPiWfeOv78CzQgksbO04zrGmToqbJutAG6HDR4n9HZtSHg
 Gd/43NwM6s39gqkRhB3eyKUczTz9v+FYjPNVCCF6BrXW2hOfoZ2qWa4I8XbAOgJ0D/TtCp3603z
 0svNA0l6pQ6lsEKawuoC9qHnuM4d9lwoSFZe5j3xqfQweL6tvCvAl1CTRlG21B+noQOo6siFzYx
 6sPYi7ZgeFxsRI+sZseFjEGkZK6Y3eAYWXTLUt
X-Received: by 2002:a05:690c:a858:20b0:8b7:c136:fa9b with SMTP id
 00721157ae682-8b7c1370675mr7809257b3.79.1797453160001; Wed, 16 Dec 2026
 12:32:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
 <20261216-drm-print-rd-mostly-v2-2-64906b347d03@gmail.com>
 <sashiko-outbox-273787@kernel.org>
In-Reply-To: <sashiko-outbox-273787@kernel.org>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 13:32:11 -0700
X-Gm-Features: Aa3M54rtFSfpqbFRBfSyABQQlH2ZGtgMLOEAZXHehJhU1cHkbKVGwsl8QFZqYgk
Message-ID: <CAJfuBxwi-NWhprhnFTjL_Mz9TAoUDeQdnU2ZU8196p+GBmk=sQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/print,
 dyndbg: restore __drm_debug to uint from ulong
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> >  #if !defined(CONFIG_DRM_USE_DYNAMIC_DEBUG)
> > -module_param_named(debug, __drm_debug, ulong, 0600);
> > +module_param_named(debug, __drm_debug, uint, 0600);
>
> [Severity: Low]
> Should this patch also document drm.debug in
> Documentation/admin-guide/kernel-parameters.txt?
>
> This changes the drm.debug parameter from ulong to uint when
> CONFIG_DRM_USE_DYNAMIC_DEBUG is disabled.  Because kernel-parameters.txt
> already has a drm.edid_firmware entry for the drm module, drm.debug shoul=
d
> be documented there too (format, behavior, and applicable architectures).
>

drm.debug is documented via MODULE_PARM_DESC (and DRM is tristate);

IIUC, kernel-parameters.txt is primarily for builtins
