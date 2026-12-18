Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C9B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cHpoY2gd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BB8410E67F;
	Sun, 20 Dec 2026 11:04:11 +0000 (UTC)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B00C1138B9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:42:46 +0000 (UTC)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-ce3ecf37de5so1617000a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797612166; x=1798216966;
 darn=lists.freedesktop.org; 
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SEnsDE8ALR1ggfU6DwTj/sVIZJXse2IQYfib4rh1plY=;
 b=cHpoY2gdfbqCZwNGbhMvj4VSqHofHxqMyI/YxUQlyWcnfITRIvopEoPIQOBUbtymEx
 3J4LLe28RoIQHS+TBzMnetUQcqOvnaSPKUeqbXp2dFzHnXD2Q0SraOReT3Cc0e7MWNpT
 jqVuktWt193zN2VtbURGGKFw6Rem3cTLC39wOnS6qJ5Fdtbu34yGqhROIOsxDrvlsy7J
 Y4nk4M5JIHWwvVHgeV9j9az29lAaunYuDj5FtbXJajb1+GmUG3XCBWsjceclZSvXdbu2
 m8Ijli105cl8Ms2k6v/zuB5xH4B4FJ3b8W35MmaXTXuPJc7eiDXuBlhAkVk1vEeXpkoI
 0xWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612166; x=1798216966;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SEnsDE8ALR1ggfU6DwTj/sVIZJXse2IQYfib4rh1plY=;
 b=bU7DPGpfGXJWccM52X1B9/6qG3Aej1/MNxxfAROWibpKyzjrq7RvPjp70CGUUdpWOh
 hi4YpSrJlH0RPHC8yZt/Ciljkj6ZOdIVcqXe4mSVWHEisSbcnDa0yIi3NvCHuTHmMTbH
 /0TP8Aw6jb7wEjXBtIHn0Tr2R+MrB2fhEeWnSkJe7WpIrScr86e9ObH0r8sJb+Kg1pVa
 JylT+wv4snhbm+fg3r94EN6lkbBzeiMsQKUDaTWjQ9x9ZLCfehtBo7RngF0GlzBovbxj
 ygEo1zJJAlcme7+wAPkp0iO+tHSgqcnc4cX9rwivOL0le5dH3QXSDvOS5GKEYgdkCgYB
 Vf6A==
X-Gm-Message-State: AB4q+uG0k9TwVhvKCgsfHOY+lGUFqs0LRUuqW0NwGTFxpdwXiixnxF0d
 P6tWKWAzpONQlIJQK+jQspL0zEZxUQFrdhD8R/uBjW6pvOioZIpgk/0hpoH05qjKhYI=
X-Gm-Gg: AZFdTZfEQfm5hSmxUIDIp/C5NiqyGmWv3MPUOYX2OxydZJGIwsmo8ozFy6W5hEwvQ23
 9A5s1TpojuFQz1TzLM6+37YrcOwK96E0oSi7Kbtsxm6TdiHDLrBzswGh0j1cZ0rFysgx6utrhL/
 TlY/nO02NacyaWiLbakT9GfM9fXE6pJvK8ncCr46kkOYiFGFBv9eF3EhbA4L3leVkmxvn3RR7gh
 jppxh1xasiYrl3sLwdWuzlh44Vi1soDKApuUsqo31MT/jcCrh9kSyFHN7thxl7xBpp89COcpnpB
 noO8XxQxHoffFNtUlS8VbBMuWsjseAmPnYqAH+EQklif4r+YMsxV9dg37+MOfq0X6y33SuRXj9x
 kJLM3lJyMAr1NIHoBX+g2AnXSXsauy6TwKQ2hiW38aS7RfbkoNhGx5guTB5xS0TIiUZWMhGlYRQ
 vg8xWckYnX/WAsDJ6k86CDX9HjeeJJhBZh4m9CNf9oquQ2aLmjOqS6JNJHGx9BnjefWTQrQ7WPn
 h9vmpMl4hT0nhOUeDDqAQ0B9PLZ1d+Be/S8NUwxKVnUeMOkVUefW356hpY4H5qh+tWvH1GoZMKR
 rbpusAvgM0BgsjwnQL90fU02f7RqyGvAH+A5fNpiIYH8VaU=
X-Received: by 2002:a05:6a21:4ea2:b0:3e1:d13f:5fa9 with SMTP id
 adf61e73a8af0-429ea498541mr5769484637.73.1797612165748; 
 Fri, 18 Dec 2026 08:42:45 -0800 (PST)
Received: from localhost ([71.212.200.170])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-ce3e1323b1asm8910221a12.13.2026.12.18.08.42.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:42:45 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Andreas Kemnade
 <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
In-Reply-To: <289ec1f2-63e5-4233-b255-c0581a3e6b24@ideasonboard.com>
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
 <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
 <20261217133941.499fd198@kemnade.info>
 <289ec1f2-63e5-4233-b255-c0581a3e6b24@ideasonboard.com>
Date: Fri, 18 Dec 2026 08:42:44 -0800
Message-ID: <7hik0qk0aj.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomi,

Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> writes:

> On 17/12/2026 14:39, Andreas Kemnade wrote:
>> On Thu, 17 Dec 2026 14:10:24 +0200
>> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:
>> 
>>> Hi,
>>>
>>> On 15/12/2026 21:03, Kevin Hilman wrote:
>>>> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
>>>> but not omapdrm's global state.  Suspend's disable commit releases the
>>>> planes' hw overlays from the global overlay map; resume restores the
>>>> saved plane states, which still point at those overlays, and
>>>> omap_plane_atomic_check() keeps them since nothing seems to have
>>>> changed.  The map now says the overlays are free while planes use them,
>>>> and the next suspend warns when it releases them again:
>>>>
>>>>     WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
>>>>
>>>> Drop a plane's overlays in atomic_check when the global map doesn't
>>>> assign them to the plane, so that a visible plane gets overlays assigned
>>>> again.
>>>
>>> This sounds a bit odd to me. If the issue is that suspend/resume messes
>>> up the state, shouldn't the fix then be at suspend/resume? Why does it
>>> have to be in atomic_check? So why not clear the overlay and r_overlay
>>> at omap_drm_suspend (or resume).
>>>
>> I think the issue is that the overlay does not come back after resume, because
>> at some point an old state is restored and the overlay is not moved around.
>> Do not find my logs at the moment.
>> But with this odd fix this all seems to work with OMAP3 + DPI/SPI Panel.
>
> Yes, I didn't mean the fix doesn't help. I meant how the fix is 
> implemented didn't look good (as in, what I'd try) to me.

Thanks for the feedback and suggested approach.

I'll fully admit to vibe-coding this since I don't fully understand the
architeture of omapdrm.  I'm simply working on getting suspend/resume
stable on some of these legacy OMAP devices, and this "worked for me" :)

I'll submit a v2 based on your suggested approach.

Kevin


