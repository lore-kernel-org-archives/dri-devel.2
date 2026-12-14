Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E450E606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YjXEB+KR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CD2E10E3C2;
	Mon, 14 Dec 2026 12:03:20 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35D2C10E3C2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797249793;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
 b=YjXEB+KRLBcSmUik4EwTDfjF3ZWYLMga6xedNCFLPV1gaBSh37ttONNu1G2buzajGG/rCD
 vS5C9pKmnajwyWqNiYOX/HWymYy+gkX4Ul54Uy1rN5aq24QHJp/jjTXOhKEM30dukReRGh
 KyfZI9NtWcjCrjKZ40Z+RZ1+k8TRy94=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-VdzReg3XNQy9a8i2rtVnxA-1; Mon, 14 Dec 2026 12:03:11 +0000
X-MC-Unique: VdzReg3XNQy9a8i2rtVnxA-1
X-Mimecast-MFC-AGG-ID: VdzReg3XNQy9a8i2rtVnxA_1797249790
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a68703d177so1898604f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:03:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249790; x=1797854590;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
 b=ol0LmQ9Yv3TNCnkAOENfyzN/0zmd+fFldWGGEkrFaFOoKqVaJ1QPcZd86rM4/nLKih
 LbqKpCGzKfMiL5TZHCPWsHVzq4I+DkF4IgLB4Lxpznq22r65gumfY1vbnIW4J6VC+Fve
 5ShPVMyomMA0z3WbHixUQ5jrtg2MvU8Iad49p0f11qk6QZTi8ithA8AI1Zsb70xsQm20
 lAtFDBQ78SHEUxZviCd/hKiNkCkMXrC45XklVdus51sZ3FfcHlL6Ct5xgUwRK5MBjPK1
 jrv0xsYjUboWHpT194YFiEM2gmmAL4fWamOcxhiNWLsr8gm4S6NSX2IKn21yYt1g6+s4
 XMdg==
X-Forwarded-Encrypted: i=1;
 AL+hErHDpvYJG4iZJ9GiYwVbYw4ynMVWiUsT60C3zmp7IDP/jlrZFPK3JFBvQ0JreE5mB7lDYPALlelKZFc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHvD04DtnIr03pX5u2Wnx1HFX6VBsyEwxCOdoVSQUIsYp54r0C
 0sk1ZdNU7PYjqobA/oAFSJdZX68ISC+6TNszKoAn8OjmFb4mxFTXFzb/6MJbZ6/REcFCT6y6PTC
 PAcq6F4Isn9pAtCloJkhWWWppKn2IoDVmjdUq5g2VbYILJle8wRqzPfH1qo+sLr/v7sHRKw==
X-Gm-Gg: AZFdTZdptqNpiaAP1hsRRsp9E9ecV1visLRuSem90n+CRRi85rh4Clqpph5IjNC1vHC
 J9aNrBiJaat9R4dna6+KWHxjYpjrT4zOo32nJkrdcmidfpLVyDjcQS5dvFsM/i8hXBsfmBAflio
 4uo7pmZ80E3ioRTNVJiFdtSFH+mehmilUB8kVEeHnaTAeEsV4ylkaAdH9fU6DF0JiEQkWZ/Cx5c
 JshuS0bE12W9Njn59ObjtweS2jbj4l4+V1fAv4CfMVyxML92SRpm6W/TDpnEyHmyQoy+n4XbVcM
 6rcnyEBy/dxkLLPSGHbrSjT153iNE2QUCk/Zb3cyZgfuqLAGg2H/jH0MOLNYsCTbsinzSU0hWSG
 7kL16GL0lofKUz2T8U4q4jPYsi5DkwF8hnI3AsyIolqxZbfjIc+QyfAnXxoTDoK7LLAmRfo6vGi
 ikaSQK8sHzet5iL24SUBxfbdmhBVCLPWB+O2zy3Mo=
X-Received: by 2002:a5d:5c8a:0:b0:4b7:80c1:11bd with SMTP id
 ffacd0b85a97d-4e4e78f338dmr10486358f8f.35.1797249789852; 
 Mon, 14 Dec 2026 04:03:09 -0800 (PST)
X-Received: by 2002:a5d:5c8a:0:b0:4b7:80c1:11bd with SMTP id
 ffacd0b85a97d-4e4e78f338dmr10486304f8f.35.1797249789218; 
 Mon, 14 Dec 2026 04:03:09 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm10020035f8f.9.2026.12.14.04.03.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:03:08 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, Haneen
 Mohammed <hamohammed.sa@gmail.com>, Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, Harry Wentland
 <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>, Jonas
 =?utf-8?Q?=C3=85dahl?= <jadahl@redhat.com>, Michel =?utf-8?Q?D=C3=A4nzer?=
 <mdaenzer@redhat.com>, Pekka
 Paalanen <pekka.paalanen@collabora.com>, Sebastian Wick
 <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, Victoria
 Brekenfeld <victoria@system76.com>, Xaver Hugl <xaver.hugl@kde.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Maxime
 Ripard <mripard@kernel.org>, Daniel Stone <daniel@fooishbar.org>
Subject: Re: [PATCH v13 4/9] drm/tests: atomic: Add tests for
 drm_atomic_commit_fill_with_defaults()
In-Reply-To: <20261203-drm-reset-state-flag-v13-4-b09f19f64e64@kernel.org>
References: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
 <20261203-drm-reset-state-flag-v13-4-b09f19f64e64@kernel.org>
Date: Mon, 14 Dec 2026 13:03:07 +0100
Message-ID: <xlv1o6aonk78.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bKw2zNQ0qz5eSRK8iN3nz57MqaNmVHGz-f5Lq8hCD3g_1797249790
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maxime Ripard <mripard@kernel.org> writes:

> drm_atomic_commit_fill_with_defaults() is used by the
> DRM_MODE_ATOMIC_RESET flag to bring all objects back to their
> pristine state. However, it has no dedicated test coverage.
>
> The first two tests check the reset cycle: that a reset returns an
> enabled output to a fully disabled state, and that committing the
> default-filled state succeeds.
>
> The four others check the derived state the reset has to take care
> of, since the atomic helpers only recompute it when something
> changed: the color management changes reported through
> color_mgmt_changed on the CRTC and on the plane, the zpos
> normalization being asked for, and re-applying the same
> configuration on top of the reset not requiring a modeset.
>
> Suggested-by: Daniel Stone <daniel@fooishbar.org>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
