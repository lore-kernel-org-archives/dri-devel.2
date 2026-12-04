Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C040D606A337
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=susUnOqM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F7CA10EBF7;
	Fri,  4 Dec 2026 15:23:03 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 354B310E9BF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:22:56 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so681984f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 07:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796397774; x=1797002574; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nYTCJ6EBPcySkDmQpIXaLebW/UGfiM7mYW1C6bW7k7Y=;
 b=susUnOqMhybsH+/3cGFBXqcz9SviJ0zSff3mw89WesRNzgisbZ9rd+J4SlQq7k+GTJ
 dKso/HRJaa5Zztxgbwht55NNWaJCevg4ZR1YMUlDi21eV2/3UgfTxKE5n2DaKJq9OzYr
 7pzzdh35/PQrrjYNzJerKJwPFQYVqCzjD444fVIfmAxCFoVEX1bLhstj6S+PaTmNmUCm
 TKDGWGz037f/0o6LodC+qI9Lcb7U74FA1qJm03RHMXxDOE0uTIcXEmCcrEQxdCwjF1Zc
 s2R4me5kv08wljJMXXlxvoAvZf4KdqjspohsXoxWHzJWG6v5dSm+tO15GMLddKn9fCMg
 O32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397774; x=1797002574;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nYTCJ6EBPcySkDmQpIXaLebW/UGfiM7mYW1C6bW7k7Y=;
 b=n3wVzUAng41SfNM5YA9cMVYN/fnSdsE8VO4ZBBaHTyJOT6+vLWE33HAadIY8cLP6Xs
 ekjyRfMu/Mc7kMZXe9eRYsIjInxU+U/jTUM1D5LC6xRjlQdWOJZBtGIdXgDf0MWPgbdr
 ubrSAhCBNmK+yfGngPZK5U/InjRqglpq2P+xap7NCNq1xi7Vy833uT+UhQt1T+BZhysr
 0BtxkXymWnJKZ4wK4FQi5a6IoxVsTG2A7YakLamiMnHVRiYnMDMYCbhvuiG4fh1JvA2n
 VxNcK3+2NS6/TopWcL8cxohiNustIdvbpnU9W0oY4JGz0QtleABCSns3w3YJDL5CKhkT
 ZyzA==
X-Gm-Message-State: AB4q+uGRnNime7a+XwKvkg1l/y7S+htWDmHh2BqgMblJUZQ0GXV7tBwj
 gwoGFlj5poKJT7TN46EC9dgAcllWuF+grQ9QcpMsFo/36SF4yVzGHdn4AFE5Hkc9I1Q=
X-Gm-Gg: AZFdTZdP6DBrVf7xkfEQ5VSKuaovpradqqUi3JtT9nuXBoM1Rx5bcY1U3aJ9fEmuXgu
 +1wbai/38CvjX2d3UtYsFyrjbJwwG9Lx9LA0Al6/reWApWjRAvpeIfNQvgVowqft0PgzEaHhN4h
 0vHWqB6mQg7XKITpi/fyV6uaNlmFt+GOWKjG2e++/wHVAlSb9D+XoUAFD1pd589sfwMpsBUxfhg
 SPbhadzYb8M81vkZ+xDoKVcp7h2WTP9CxKNUFckDWvgFT+zNQmzUi2fyumypLzujJ2ozOgWPQYJ
 LrU93LzDd9cI65HRkWecN2NtYeP182itFvajTKI3JSjxhvvfj1PpthSUwNKFx7kQu0NOCWQCoI9
 qLQUfEu3XYyY9cFgtH5bN6uhToATGfTzCNlbhJgKHqJ0yt+GKW9tJC1BM7/Sc0nHD5W7dY9VY5F
 c5vYeinC/Ceqm5Cp03Qnk5tROvIG68OU8ggq+DrJRXIrd1oAnnZICQGFt60NvZkqZpVM0dYoncd
 29Q0yq9KLiSfdBgb4pFXMNT1wkXYmE6jHl2zFdJP/6I19c+tTNZZlIeI8voQKJW4ct8K/CAoZm9
 vS9oYr6GAUW71j1usl/W3GgJUitPBnIrZF55VXKCjgZa
X-Received: by 2002:a5d:5f43:0:b0:4cd:f74a:cc73 with SMTP id
 ffacd0b85a97d-4d1ec44b2a9mr5037428f8f.45.1796397774265; 
 Fri, 04 Dec 2026 07:22:54 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm5591654f8f.34.2026.12.04.07.22.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:22:53 -0800 (PST)
Message-ID: <2e4903c3-ad6b-4ff7-8019-0d6f84740d10@ursulin.net>
Date: Fri, 4 Dec 2026 15:22:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: fix drm_master_check_perm bypass
To: Chia-I Wu <olvaffe@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03/12/2026 18:40, Chia-I Wu wrote:
> When an unprivileged client races with a privileged orchestrator as
> shown:
> 
>    unprivileged client (A)            privileged orchestrator (B)
>    -----------------------            ---------------------------
>    any ioctl:
>      drm_file_update_pid()
>        filp->pid = A
>                                       DRM_IOCTL_SET_MASTER:
>                                         drm_file_update_pid()
>                                           filp->pid = B
>                                           synchronize_rcu() <-- sleeps
>    any ioctl:
>      drm_file_update_pid()
>        filp->pid = A
>                                         drm_setmaster_ioctl()
>                                           drm_set_master()
>                                             was_master = true
> 
> the client permanently gains the ability to set/drop master because
> drm_master_check_perm returns 0.

Tricky, it took me a while to make sense of the sequence. So the key is 
update_pid runs before was_master is set, and therefore file->pid can 
get overwritten by the unprivileged client.

What I don't understand whether this is a realistic use case which can 
happen somewhere, or a theoretical race? B is privileged, it has the drm 
fd open already, but is not the master? What is it then and why it is 
obtaining master again? It has shared the fd with unprivileged client 
*before* it decided to become master again?

> Replace was_master with master_pid and update drm_master_check_perm to
> check only master_pid instead of was_master+pid. drm_file_update_pid can
> no longer affect drm_master_check_perm.
> 
> drm_file_update_pid used to check was_master without master_mutex. Now
> that the check is unnecessary, remove it to get rid of the data race.
> This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
> always shows the latest pids even for clients that can become masters.

This I think is fine, I don't think anyone would depend on "sticky" 
master pid. Even better as you say for some use cases.

> 
> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/gpu/drm/drm_auth.c |  7 ++++---
>   drivers/gpu/drm/drm_file.c |  9 +--------
>   include/drm/drm_file.h     | 22 +++++++++++-----------
>   3 files changed, 16 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
> index e5013b870ba06..9fa30b3ff52a4 100644
> --- a/drivers/gpu/drm/drm_auth.c
> +++ b/drivers/gpu/drm/drm_auth.c
> @@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev, struct drm_file *fpriv,
>   	if (dev->driver->master_set)
>   		dev->driver->master_set(dev, fpriv, new_master);
>   
> -	fpriv->was_master = true;
> +	if (!fpriv->master_pid)
> +		fpriv->master_pid = get_pid(task_tgid(current));
>   }
>   
>   static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
> @@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
>   static int
>   drm_master_check_perm(struct drm_device *dev, struct drm_file *file_priv)
>   {
> -	if (file_priv->was_master &&
> -	    rcu_access_pointer(file_priv->pid) == task_tgid(current))
> +	if (file_priv->master_pid &&
> +	    file_priv->master_pid == task_tgid(current))

The non-null check could possibly be removed. If master_pid is NULL the 
condition can never be true because task_tgid(current) is never NULL.

On the overall I think the patch works. Just that as I said above, I 
cannot figure yet out if the race is real ie. how does one get into the 
situation that it may become real.

Regards,

Tvrtko

>   		return 0;
>   
>   	if (!capable(CAP_SYS_ADMIN))
> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> index ec820686b3021..8e1db4f779926 100644
> --- a/drivers/gpu/drm/drm_file.c
> +++ b/drivers/gpu/drm/drm_file.c
> @@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
>   	WARN_ON(!list_empty(&file->event_list));
>   
>   	put_pid(rcu_access_pointer(file->pid));
> +	put_pid(file->master_pid);
>   
>   	mutex_destroy(&file->client_name_lock);
>   	kfree(file->client_name);
> @@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
>   	struct drm_device *dev;
>   	struct pid *pid, *old;
>   
> -	/*
> -	 * Master nodes need to keep the original ownership in order for
> -	 * drm_master_check_perm to keep working correctly. (See comment in
> -	 * drm_auth.c.)
> -	 */
> -	if (filp->was_master)
> -		return;
> -
>   	pid = task_tgid(current);
>   
>   	/*
> diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
> index 6ee70ad65e1fd..a3379c98fb91a 100644
> --- a/include/drm/drm_file.h
> +++ b/include/drm/drm_file.h
> @@ -214,17 +214,6 @@ struct drm_file {
>   	 */
>   	bool plane_color_pipeline;
>   
> -	/**
> -	 * @was_master:
> -	 *
> -	 * This client has or had, master capability. Protected by struct
> -	 * &drm_device.master_mutex.
> -	 *
> -	 * This is used to ensure that CAP_SYS_ADMIN is not enforced, if the
> -	 * client is or was master in the past.
> -	 */
> -	bool was_master;
> -
>   	/**
>   	 * @is_master:
>   	 *
> @@ -276,6 +265,17 @@ struct drm_file {
>   	/** @master_lookup_lock: Serializes @master. */
>   	spinlock_t master_lookup_lock;
>   
> +	/**
> +	 * @master_pid:
> +	 *
> +	 * Process that first acquired master capability on this file, or
> +	 * NULL. Protected by struct &drm_device.master_mutex.
> +	 *
> +	 * This is to allow the same process to drop or re-acquire master
> +	 * capability even without CAP_SYS_ADMIN.
> +	 */
> +	struct pid *master_pid;
> +
>   	/**
>   	 * @pid: Process that is using this file.
>   	 *
> 
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261203-drm-master-52b01685dfd7
> 
> Best regards,
> --
> Chia-I Wu <olvaffe@gmail.com>
> 

