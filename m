Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE5B606A680
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj/AX32f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60B5D10FC26;
	Tue,  8 Dec 2026 15:44:23 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52FF210E50C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:53:59 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b43d6c3485so443953a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796640839; x=1797245639; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8rYkhBjCebH+Lmml0t152YbouLW2TYpIiKc51kJ1kqg=;
 b=Nj/AX32fBVz0iFD6073UqQpJJV0q0Hd7xxztffmgpaj0wP2hp/tGNboy7hvuXEgqyW
 V5sdgeVWMHibIOJRSHyOWT70ko8sfYMm33ldO2RvJNJLbHogQEqZYdKy6/hPsUAgTTRf
 cjHqwfHfsiU4E1G4AdXuWhl27qw5sLG7h5SQ32+4cMJ+cmv2u9CNqC3xr7p15Vkp2iH+
 M2TdMgY7+9D2GqjuvGPyedEVWdjlezRpJaCbNSIL13YK3oKU00DDTHpAkuQP7m9wjLHH
 oZ1w47OwEijfMYxaMNCgnuM4un7C2PauFIvG5gE9gTPn6HcZ8lg0FKDhTpq/01/TjPev
 1ceQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796640839; x=1797245639;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8rYkhBjCebH+Lmml0t152YbouLW2TYpIiKc51kJ1kqg=;
 b=0scEwox8qTFE9L+Er6CG0bzcNwgjDkJXPgyPAwKDYF7IyHAgc87ELOY7ThltQ4RpkL
 DNE1dbHyShtDIHAfpw8iRIFbx2Oidv/haN65x4X5jxZGZhn6y0bk0Xjd3Y8VrYNC4Lyk
 B0Wa/hfOSPIENynUVIK7j/jzRkBzwcDn7uedebydWzkG43KnfAAV/AxmHnoMedZVYaS9
 yZ++Un/YI+ezB9vd2zPDs0KgDsa1O/g7Y1lMfMEvWrpgbmaPcTPfpWMbeXKcJN6qGEKj
 7aCk5jIM6Tw8PcoPQP0NFIoQFIALGPlMqjUfR/GLQqChMR9jbaWThX9jdNiPBFgCQews
 V0Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErGeb0x/ZJgi/ZntaWkWj97Uac0BmZw5gsQIwytzuBLAWcJne/8TuLUmTjdfVwyin18eaFvi5k72EAg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtGhBGDBYB3xreWTtrDXFCi4JyKIR5gNej53CeqvCOyi69Mu+c
 itApVAasHwJ4/oRelH19nxsTCbwi7rx1bQXpEgb5Tvz2pZfrI7yGgsOk
X-Gm-Gg: AZFdTZfVwsLyFfj8iQLQWMH+9peJD6T58TOdj//HihzW02yu8qNd8nPllKqktpjX1fh
 cjEIWO5oUlgAUzW+8uuy/UqChWyN+0o5g6KRQ+eq+fsnTy5ItUInFFIpgeY9dHYGr1tRm+lPbnS
 kfxu6AucVrFDfoK4CoKwoymyZnJ77bUsaoEwNNS7q4dG+l0Cn0NHX93Zp4Bnll1wE2GT4ayYuye
 PjT9qoPl28n3GISd5A68ZqFErVhkHb5TfWG+zELiXWnieumfJmkcFQRPOYBHer6mYOsBYSH7kXk
 lzLw5eraQnAobwU9XHgHLxWIF83X0KuKfdiFq0sJYLom4YPMhlAihN1X5NNwJaMIN3kZAvvdqAG
 N/cjWndB3IuNqDNlsB4ajAGY4UTpmmTTSWKXI6dvfr4afRJKcf4W6tJxgtjNNv+9UeOb0cIub53
 nkNuY1oUGQLWLxb7AuZP5/F2NYsJwxXOinBLrbxzNr8GIwgzPCHYlEANkZRc05nJV9b8++y2ev/
 cQHBOaYDWfoyHDwVdHJT4BlhDVP7Z5Py8xXOna67McuNwVBedB9HZ6YxB3tzDDkIof7H3OzChHu
 YAyfu+zWe0K7exGCzGjHJimHjA==
X-Received: by 2002:a17:90b:3144:b0:3b7:e58d:8cad with SMTP id
 98e67ed59e1d1-3b7e58d8d35mr7409941a91.1.1796640838811; 
 Mon, 07 Dec 2026 02:53:58 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d5e934sm22045181a91.10.2026.12.07.02.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:53:58 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are
 ready
Date: Mon,  7 Dec 2026 18:53:53 +0800
Message-ID: <20261207105353.1950259-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
References: <20261206112958.929358-1-wirsbf@gmail.com>
 <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:13:01AM +0000, Tvrtko Ursulin wrote:
> For example what if we simply did this instead of the revert:
>
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index fd59844cb989..8bf4a9847b5b 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>                  sched = drm_sched_pick_best(entity->sched_list,
>                                              entity->num_sched_list);
>          rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -       if (rq != entity->rq) {
> +       if (rq && rq != entity->rq) {
>                  drm_sched_rq_remove_entity(entity->rq, entity);
>                  entity->rq = rq;
>          }
>
> Doesn't that eliminate all the problems with runtime sched.ready games?

Hi Tvrtko,

Thanks for the review. That looks much cleaner.

One small detail: if we skip updating entity->rq when rq is NULL,
should we also move the num_sched_list == 1 clearing inside the
if (rq) block?

	if (rq) {
		if (rq != entity->rq) {
			drm_sched_rq_remove_entity(entity->rq, entity);
			entity->rq = rq;
		}

		if (entity->num_sched_list == 1)
			entity->sched_list = NULL;
	}

Otherwise, if a driver narrows an entity to a single scheduler via
drm_sched_entity_modify_sched() (e.g. vcn_v4_0_limit_sched()) while
that scheduler is temporarily not ready, clearing entity->sched_list
before the switch succeeds would leave entity->rq stuck on the old
scheduler permanently.

If this looks good to you, I'll send an updated patch with this
change.

Regards,
Li Sheng
