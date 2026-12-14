Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BCD606A331
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=mJA8OsVJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BC710E561;
	Mon, 14 Dec 2026 11:46:44 +0000 (UTC)
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net
 [178.154.239.207])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFF5110E582
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:46:37 +0000 (UTC)
Received: from mail-nwsmtp-smtp-corp-main-68
 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
 by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 3ADDD800E1;
 Mon, 14 Dec 2026 14:46:35 +0300 (MSK)
Received: from i115078296
 by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id UkVcRt0aUuQ0-9hXCk6EC;
 Mon, 14 Dec 2026 14:46:34 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1797248794;
 bh=00/3aUe8l34w9U4oXOMZZpc43cAzITB7K1DNRCvdm1I=;
 h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
 b=mJA8OsVJWBt1nyrtHVA0TRmoG8lE+gHrw80YcuAwG081cH1C+BOMlXR5SnmToW1YC
 fdrz/qJngISUqv4yUjDh6CMA4rLPwd/r9IN7qmWCavnZGzupiwP3PPKaHOUMTduHnW
 ltNasGpNRbDu+GBkS/4YfFZj5Ca2M84fwqommgmE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68;
 dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
Date: Mon, 14 Dec 2026 14:43:08 +0300
In-reply-to: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Message-ID: <86pkv484q5.fsf@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:

> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>
>> efifb and simplefb acquire their framebuffer apertures after mapping the
>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>> the range before accessing it.
>>
>> Also check the framebuffer size against the memory resource before
>> simpledrm acquires the aperture.
>>
>
> I think is better if you split the simpledrm change as a separate patch.
> Usually Helge merge the fbdev patches and the simpledrm change will go
> through drm-misc.

Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
patches (that will be simple mechanical split, no functional change)?

>> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
>> ---
>
> Acked-by: Javier Martinez Canillas <javierm@redhat.com>


--
Best regards,
Mikhail Rudenko
