Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38A2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AmU5f1Nx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45D74112F1C;
	Thu, 10 Dec 2026 21:56:11 +0000 (UTC)
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net
 [178.154.239.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23D49112F1C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:56:04 +0000 (UTC)
Received: from mail-nwsmtp-smtp-corp-main-57
 (mail-nwsmtp-smtp-corp-main-57.yp-c.yandex.net)
 by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 1159380E74;
 Fri, 11 Dec 2026 00:56:02 +0300 (MSK)
Received: from i115078296
 by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id wtbkXX1ZQ0U0-0wG99PIP;
 Fri, 11 Dec 2026 00:56:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1796939761;
 bh=GD/IkjnXNXL4NFy+OzLT6zAiCrZNWwsipss0vdMwrEk=;
 h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
 b=AmU5f1Nx+tMd2A6vfc98cK2/HfOpbN+oMazhrY+O9Jz3fmt1OxC05smnVqpO7JzZe
 hPEAwaz0MkRG2g3pSRL9p8BuYLUw96Xj8k0cqAoOhy76tWcwGtXh6att8xTk0UFp/Z
 Cf2gB9TTet8F3tQqUgikrp4tHfOKNkU6Oe2dGACA=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57;
 dkim=pass header.i=@yandex-team.ru
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
 <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
Date: Fri, 11 Dec 2026 00:26:48 +0300
In-reply-to: <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
Message-ID: <868q1wvlzm.fsf@yandex-team.ru>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Ard,

On 2026-12-10 at 18:48 +01, "Ard Biesheuvel" <ardb@kernel.org> wrote:

> On Thu, 10 Dec 2026, at 18:41, Mikhail Rudenko wrote:
>> With keep_bootcon, EFI earlycon can keep writing to the firmware
>> framebuffer while a graphics driver takes over. Add a handoff option
>> that unregisters it after framebuffer/drm device successfully acquires
>> its aperture or when a conflicting-device removal helper is
>> called. The option opt-in, default behavior is preserved.
>>
>> When handoff option is effective, unregister the EFI earlycon when a
>> graphics device driver ackquires aperture (unless it was unregistered
>> earlier).
>>
>
> Why would we ever want non-handoff behavior? Shouldn't we just do this
> by default?

This series tries to be backward compatible and require explicit opt-in
for the new feature. This way we don't break existing users' workflow,
but at the same time we can be quite liberal in what we implement:
i.e. prefer simplicity and do the easiest thing (nothing) in cases like
failed FB/DRM probes and multiple GPUs.

On the other hand, if we could drop compatibility (this is a debugging
feature after all, and compatibility guarantee is not that strong, I
guess), I would've done it like this:

1. "earlycon=efifb" does handoff like this series implements
(specifically, handoff at real FB/DRM probe, not dummycon).
2. "earlycon=efifb keep_bootcon" disables handoff.

One drawback here is that we'll porbably need to teach generic
register_console() to exempt EFI earlycon from conventional boot console
unregistration rules.

As you can see, there both pro and contra arguments for changing the
default. I don't have a strong opinion at this point. What do you think?

> (note that this is a question, not an invitation to respin the series
> with that change without any discussion whatsoever)


--
Best regards,
Mikhail Rudenko
