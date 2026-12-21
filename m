Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9BA606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gk74vMJZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CD2210E05F;
	Mon, 21 Dec 2026 10:00:03 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3821310E05F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797847196;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
 b=gk74vMJZYUsrQlm9ifv0EC3L0RQg1oQVZ6EpniAo80E64dQ4y9SbrSJQmZKQbDJKqPUgA8
 B0AzIH7Xbmi1RFsoy+w4mYpN8MXeFgKlgEY1qXu6wgk5OZLqHmcDyFh/RfcJp8J04DJ8NV
 OCBqWf+bPeqyyaJktzLPU2SPgksQglg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-S6Kx9la1OZerkc6AHlyU0g-1; Mon, 21 Dec 2026 09:59:53 +0000
X-MC-Unique: S6Kx9la1OZerkc6AHlyU0g-1
X-Mimecast-MFC-AGG-ID: S6Kx9la1OZerkc6AHlyU0g_1797847193
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4ee48b6c185so1518493f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:59:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797847192; x=1798451992;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
 b=vCM2I0qg9yY6IMrExFjfh1auu6UlM9BENrm7wGDN9+94ktGEuK0kAMl2E/g22NIN87
 31NiTt7tFqdZxDHSbsK3lmGCvLd56jzONre1x80ONOqDEXJDxZd5O4VeLslIkOcTdC7U
 3oqSpcAFVMbeRzmonVJ1LbHl68H1Ak2mWhW2tr8uM49nZIaWmgmzS3YtokEphESEOiYg
 xSkLNHlBSmiGV1fL0a/UBKP+iHbQ32AqQtghyC/ty0KvnxqE03VHCruF6Jqn88lKMyqL
 2TfzWWvC+CWPZErFm8KMFhZlyGLTm6eBNqDEUCDNYEty3x8ZAkWW50GPlcIjn2mksclK
 ga3g==
X-Forwarded-Encrypted: i=1;
 AL+hErG8a/ngPRGJG2sCnqLMkHSSd94/PrEXfEom+092NjRIUYU7GrwxGAoMTVztroDxwCtQREHPjo4qWdw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG/rQsbWj+PaaRK0VeKNLKKmokluoJ8hqR7vgnW0n//MjruMYS7
 491h9QArB5fJDZEypaS7z18BpXZ7WKHTxUVvlVWm8GmwpdylxE9V2g53dOHbbWwHPY0BmlUzdlZ
 v98/oSZuISfY6W56dZcwd+xfb1R6dbEIm58uJwG5Z79XsyLuBDkZdUu2SeVikuaM1b9f3pg==
X-Gm-Gg: AZFdTZdbXzWgb+ApBae58bhXka1sGtkmnpnZLzkaJPWxJCQPqnZ+HWhjizFpvCPaF05
 rf0cfSSX3fa4m0UzXqQFaQwUTqnXpBMSeq4LF+ClGcGdMGxxMy2RUHw1r6+FtWEtXhVKCfHrJjl
 3JxqysWgR3pqYa7b8Uk/fKpxAVa4BG/fcowTsaOGfhf/48lnjVYYZ2uFmZ5PTmxMMzsR/1lkDvq
 nJrXCu5bEZE5EpNO1f7BFvqzKNhwfRu6Yvz/2XYwcFDzUN/hTUztYxzAlPEl4WFXFRjYVRWbMvL
 yIokF0imc+FazykvbxX3wyM36AymjwUMnPhuE9quvI2/YJ4/rZ9LPS4PoA4TZKL6SCqaG28qoE0
 7TOExVyaOgUhfgRsf9DQauJ8BAh735nddTUGaf78ZCCcRVaVy4DOPIzFBD2Ho8xMXRc9AlITK4H
 HFoelrLPsJZbEYLq4U6jwtLVOh32ftUW0McZMNhTSE/+4ZsClT8g==
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4eee2765317mr9503310f8f.50.1797847192439; 
 Mon, 21 Dec 2026 01:59:52 -0800 (PST)
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4eee2765317mr9503260f8f.50.1797847191964; 
 Mon, 21 Dec 2026 01:59:51 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm10993621f8f.58.2026.12.21.01.59.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:59:51 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Amit Barzilai <amit.barzilai22@gmail.com>, Mario
 Limonciello <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the
 SSD1322 to it
In-Reply-To: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com>
 <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Date: Mon, 21 Dec 2026 10:59:50 +0100
Message-ID: <xlv18q1jnecp.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wQSQetgOm4ODXcKbemMQBRruCQZ56oqT7YQodpHanrM_1797847193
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

> Hi Javier,
>
> Thanks for the detailed review, much appreciated.
>

You are welcome.

> On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>> Instead, what about adding an .init and .set_contrast function pointers
>> to struct ssd130x_deviceinfo ? That way, you could for example use the
>> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
>> .init, instead of unconditionally call to the ssd132x_init() helper.
>>
>> The same comment applies for the rest of your logic, I really think that
>> you could make extend the other ssd132x helpers to accommodate for the
>> SSD1322 differences.
>>
>> For example, having a device_info .nibble_hi_first, .segment_width and
>> .needs_write_ram fields for ssd132x_update_rect(), etc.
>>
>> I believe doing it this way would make the driver more organized. But
>> maybe I'm missing subtleties, so I want to know your thoughts on this.
>
> This approach makes sense, and I'll rework v2 along those lines.
>

Perfect, thanks a lot.

> My understanding is that on SSD1325 and SSD1327, one column address is
> 2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
> and 2 bytes, while each byte still holds 2 pixels. My direction would be
> to use segment_width for column addressing and alignment, while buffer
> sizing, pitch, and the packing loop need to stay at 2 pixels per byte.

This makes sense.

> But, since v2 touches the shared ssd132x path and the init and contrast
> dispatch for existing variants, I'll only be able to test it on SSD1322
> hardware here and not on SSD1325 or SSD1327.
>

That's Ok, I've a SSD1327 and I can test your patches with that display.

> Finally, before I re-spin: Mario's connector luminance v12 rewrites
> the same contrast and backlight dispatch as the .set_contrast prep
> patch. Should I base v2 on current drm-misc-next ahead of it, or wait
> for his series to land first? I'm not sure what's the proper etiquette.
>

I would say that you shouldn't wait for Mario's series. Since that affects
core helpers, it likely will take longer than yours. So Mario can rebase
if your series land first. Or could drop the ssd130x patch from his set
when merging and then we can land the change to this driver later.

If you rework as I mentioned, your patches should be ready to be merged.

> Thanks,
> Fabio/
>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
