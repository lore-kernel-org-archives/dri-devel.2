Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC570606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J/KyJRjw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BCCF1133BC;
	Fri, 11 Dec 2026 13:29:41 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C5811133BC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796995772;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
 b=J/KyJRjwZmclO1A9BZNn6jpcJMKuNDdOBIR/a4iiVun7cLcxn+bix5tATZelAeL6W1JFrs
 Qe37SHk5omwoBiXd9TqQWR5J9km/ZwhSeWcVFcZnTfPQm8BzI+Gu5K++uVcehjUpCbLd7r
 O3K5Mkrojlbbkv/kHKbZuuhtOisFJAA=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-581-s92bLuqtO9yGUdNkZDfwpg-1; Fri, 11 Dec 2026 13:29:31 +0000
X-MC-Unique: s92bLuqtO9yGUdNkZDfwpg-1
X-Mimecast-MFC-AGG-ID: s92bLuqtO9yGUdNkZDfwpg_1796995770
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc1be418c4so8072485e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:29:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995770; x=1797600570;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qf6vgNIkMSOXIMmVgXRvQI7SDGDaDfbPrqgoVfqjBgI=;
 b=BwO9TOVmEVN1kwReEYWhkfEcfx5fVemAHbsp47uWO8x3CDqVzdUhY8oy0ogUw63juo
 wpYYKJmKSAaYPTBLE3+GDmcENaAObc3fQ0ZqpAYF5WZwu878AOwiK2JPv0gQs2+HKbyV
 YQjZleMC5APErGbCe1Jslu1xo8nxrY8S2HxPXaRZRKCPcX8R5w4VIlG7gBkkfdBo+luP
 YpZ4kRE0dta84nOgE76lHezpL4sVVXEJYHL4auLNVojpTDM8nPPDlAcb0NadmDJxtIPE
 aFV9pHPi6vu3mmi831/zhkX+avK37u0CKwVW5JbO7CHzAtpZ3NX/is8ApzSWzRDeCDdK
 mIYA==
X-Gm-Message-State: APuU4Z+mP80aE9Y43Fq3G09zBswW/Kq0u5GVcgrkMbXJ21mBmWmTzoKs
 SAH8U+/BXGJTaaTNnjbrFqaxp7ky8YptJYFB3cjT8BK6NwMzm2nEZ/TSWGY13qcqgBCwK1dtnmJ
 TnqztjsdFg0brgGZu3xPl7sj1xK88T20DiWA2kNtEaenZF1KQFpEar+3EBjP6j/JfI6XZwg==
X-Gm-Gg: AZFdTZf0ghs2MJGXAt04aKzksVOPsXnyF77Se8w9Dp4hhpkDhpH2Z76ocaIQbURkyXS
 wPSvDJJkEpu5z5i8YX4HafIeZYEfGIqYu/GFI6Iv4ldToq0EXLO4HAPUhRYu9uDNqmdhmmG9UbZ
 oawY6vrRjgwgu/nSEh4H24J0EoLA3pQJrTgAffDci38WAJO7PlPOqsylUEqDhCSSOnjfi+L6UTl
 pWLIDkWrNkdz0W7KoTFZLDuniC3Hl+6Ko9pivXfN5s4O7Q5rlVIuAcXZm3cHOwahqXVmhkdmCVk
 eWqcoNf4lO2LDA2KZYWhtAxdIYtm4CxijYa33zkyHNgIzfYFotZkXqdzd9Gqz1zIOHwiRBzLtFT
 ziI0JTbk7HKo9GxM/XBg0m3K8J+XW0jcJEAYiqacwFusMPfidTotGtziROJtq15gZ2GNrOSFhCP
 JYsJcHyIrUyOWVklnBSekN
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc27a34021mr51137745e9.20.1796995769997; 
 Fri, 11 Dec 2026 05:29:29 -0800 (PST)
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc27a34021mr51137235e9.20.1796995769538; 
 Fri, 11 Dec 2026 05:29:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9?
 ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a70df31sm70857385e9.2.2026.12.11.05.29.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:29:29 -0800 (PST)
Message-ID: <7f5f78f0-2d3e-4220-948e-34d99dde0c92@redhat.com>
Date: Fri, 11 Dec 2026 14:29:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/log: Give each drm_log console a unique name
To: Chris Down <chris@chrisdown.name>, Dave Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Javier Martinez Canillas <javierm@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>,
 kernel-team@meta.com
References: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2pEQzETGg9OJLYfvy-MUBhTQBDhfztN_6WnVYe28psU_1796995770
X-Mimecast-Originator: redhat.com
Content-Language: en-US, fr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 04:41, Chris Down wrote:
> drm_log_register() registers a console for each DRM device.
> Unfortunately, all of them are called drm_log with index -1. printk then
> gives each one the index of the console= option it matches, or 0 when
> it's enabled by default, so with three GPUs and console=drm_log0,
> /proc/consoles shows:
> 
>      drm_log0             -W- (E  Np  )
>      drm_log0             -W- (E  Np  )
>      drm_log0             -W- (E  Np  )
> 
> Their printing threads are all called pr/drm_log-1 as well, since
> nbcon_alloc() names the thread before printk has chosen the index. As
> console= goes by the name and index, it also can't enable the console
> of one GPU without the others.
> 
> This gets worse with the per-console loglevel series [0]. This series
> adds /sys/class/console/<name><index> for each console. With it applied,
> the second and third console above each print
> 
>      sysfs: cannot create duplicate filename '/devices/virtual/console/drm_log0'
> 
> and get no directory, so there is no way to set their loglevel.
> 
> Let's fix this by giving each console a unique index.

Thanks a lot, it looks good to me.

Reviewed-by: Jocelyn Falempe <jfalempe@redhat.com>
> 
> Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/axrdlRWteFEe_aDw@pathway [1]
> Fixes: f7b42442c4ac ("drm/log: Introduce a new boot logger to draw the kmsg on the screen")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   drivers/gpu/drm/clients/drm_log.c | 21 ++++++++++++++++-----
>   1 file changed, 16 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/clients/drm_log.c
> index 9df4217dc322..c9f145249e8b 100644
> --- a/drivers/gpu/drm/clients/drm_log.c
> +++ b/drivers/gpu/drm/clients/drm_log.c
> @@ -6,6 +6,7 @@
>   
>   #include <linux/console.h>
>   #include <linux/font.h>
> +#include <linux/idr.h>
>   #include <linux/init.h>
>   #include <linux/iosys-map.h>
>   #include <linux/module.h>
> @@ -29,6 +30,8 @@ static unsigned int scale;
>   module_param(scale, uint, 0444);
>   MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default is 0 (auto)");
>   
> +static DEFINE_IDA(drm_log_ida);
> +
>   /**
>    * DOC: overview
>    *
> @@ -348,6 +351,7 @@ static void drm_log_client_unregister(struct drm_client_dev *client)
>   	struct drm_log *dlog = client_to_drm_log(client);
>   
>   	unregister_console(&dlog->con);
> +	ida_free(&drm_log_ida, dlog->con.index);
>   
>   	mutex_lock(&dlog->lock);
>   	drm_log_free_scanout(client);
> @@ -439,14 +443,14 @@ static void drm_log_unlock(struct console *con, unsigned long flags)
>   	mutex_unlock(&dlog->lock);
>   }
>   
> -static void drm_log_register_console(struct console *con)
> +static void drm_log_register_console(struct console *con, int index)
>   {
>   	strscpy(con->name, "drm_log");
>   	con->write_thread = drm_log_write_thread;
>   	con->device_lock = drm_log_lock;
>   	con->device_unlock = drm_log_unlock;
>   	con->flags = CON_PRINTBUFFER | CON_NBCON;
> -	con->index = -1;
> +	con->index = index;
>   
>   	register_console(con);
>   }
> @@ -458,22 +462,29 @@ static void drm_log_register_console(struct console *con)
>   void drm_log_register(struct drm_device *dev)
>   {
>   	struct drm_log *new;
> +	int index;
>   
>   	new = kzalloc_obj(*new);
>   	if (!new)
>   		goto err_warn;
>   
> +	index = ida_alloc_max(&drm_log_ida, SHRT_MAX, GFP_KERNEL);
> +	if (index < 0)
> +		goto err_free;
> +
>   	mutex_init(&new->lock);
>   	if (drm_client_init(dev, &new->client, "drm_log", &drm_log_client_funcs))
> -		goto err_free;
> +		goto err_free_index;
>   
>   	drm_client_register(&new->client);
>   
> -	drm_log_register_console(&new->con);
> +	drm_log_register_console(&new->con, index);
>   
> -	drm_dbg(dev, "Registered with drm log as %s\n", new->con.name);
> +	drm_dbg(dev, "Registered with drm log as %s%d\n", new->con.name, new->con.index);
>   	return;
>   
> +err_free_index:
> +	ida_free(&drm_log_ida, index);
>   err_free:
>   	kfree(new);
>   err_warn:
> 
> base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa

