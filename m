Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819AB606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=GD6U3VXQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB01310E980;
	Thu, 17 Dec 2026 07:42:32 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0A7710E976
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:Cc:To:
 From:Subject:Message-ID:From:Reply-To;
 bh=AVtqcCEeJJwN911HKM4/RrdBccONJilNASOxKmHfxak=; t=1797493346; x=2112853346; 
 b=GD6U3VXQw1/3s2l0sj3FTssXZw0alH/jogWyBeojJATI1x81Ls54RCbA1pfQ+lSEeogbeBgTU+/
 6lk9XcvF4Fr/+5wFE95R1I3YHYsqmte5iFFnfLOL/BaUgcsd7LAKnpbo3O568lV4EUHwiFL4jtC7Y
 18yiU5EwTAFbZUiFEnM3N2WNDBTPinE6DWcq74uWXn2XZUeubA+VYLh1D7ptYTFN4W9TrzNaiTM3O
 Oz2J5GeJfC6sNaV7t0jxpU32knUfOUHG/q5nQirZSNZTMUM8EwD63bHQfGMwxRRRKOvk+DsEIKBNz
 LsiyPbiMLWo0qZTCRXANztfkOIhQ2TwyscvQ==;
Received: from [95.39.148.210] (helo=[192.168.0.17])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <itoral@igalia.com>) id 1xe689-00000007D29-12Fn;
 Thu, 17 Dec 2026 08:42:25 +0100
Message-ID: <a1fefdf9df592693d2399d5e9e0e469bc6f43bce.camel@igalia.com>
Subject: Re: [PATCH] drm/v3d: Throttle clients with too many pending jobs
 per queue
From: Iago Toral <itoral@igalia.com>
To: =?ISO-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>, Melissa Wen
 <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com
Date: Thu, 17 Dec 2026 08:42:14 +0100
In-Reply-To: <20261217004553.3028638-1-mcanal@igalia.com>
References: <20261217004553.3028638-1-mcanal@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

El mi=C3=A9, 16-12-2026 a las 21:43 -0300, Ma=C3=ADra Canal escribi=C3=B3:
>=20
(...)
> diff --git a/drivers/gpu/drm/v3d/v3d_submit.c
> b/drivers/gpu/drm/v3d/v3d_submit.c
> index 101bd2880fcb..43d769f07420 100644
> --- a/drivers/gpu/drm/v3d/v3d_submit.c
> +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> @@ -144,6 +144,13 @@ v3d_job_free(struct kref *ref)
> =C2=A0	if (job->perfmon)
> =C2=A0		v3d_perfmon_put(job->perfmon);
> =C2=A0
> +	/*
> +	 * Wake up throttled submissions only if the number of
> pending jobs
> +	 * has drained to V3D_RESUME_PENDING_JOBS.
> +	 */
> +	if (atomic_dec_return(&job->client_stats->pending_jobs) =3D=3D
> V3D_RESUME_PENDING_JOBS)
> +		wake_up(&job->client_stats->pending_wq);
> +

This works because pending_jobs only ever changes in steps of 1. I
don't think that would change in practice but if we wanted to make this
robust against such a change I guess we could do this instead:

if (atomic_dec_return(&stats->pending_jobs) <=3D V3D_RESUME_PENDING_JOBS
&& wq_has_sleeper(&stats->pending_wq))
        wake_up(&stats->pending_wq);

Maybe not worth it, so take it or leave it, either way:

Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>


> =C2=A0	v3d_stats_put(job->client_stats);
> =C2=A0	v3d_stats_put(job->global_stats);
> =C2=A0
> @@ -260,12 +267,26 @@ v3d_submit_add_job(struct v3d_submit *submit,
> enum v3d_queue queue)
> =C2=A0{
> =C2=A0	struct v3d_file_priv *v3d_priv =3D submit->file_priv-
> >driver_priv;
> =C2=A0	struct v3d_dev *v3d =3D submit->v3d;
> +	struct v3d_stats *stats;
> =C2=A0	struct v3d_job *job;
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	if (queue >=3D V3D_MAX_QUEUES)
> =C2=A0		return ERR_PTR(-EINVAL);
> =C2=A0
> +	/*
> +	 * Once the client has V3D_MAX_PENDING_JOBS unfinished jobs
> on this
> +	 * queue, wait until they drain to V3D_RESUME_PENDING_JOBS.
> +	 */
> +	stats =3D v3d_priv->stats[queue];
> +	if (atomic_read(&stats->pending_jobs) >=3D
> V3D_MAX_PENDING_JOBS) {
> +		ret =3D wait_event_interruptible(stats->pending_wq,
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 atomic_read(&stats-
> >pending_jobs) <=3D
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> V3D_RESUME_PENDING_JOBS);
> +		if (ret)
> +			return ERR_PTR(ret);
> +	}
> +
> =C2=A0	job =3D kzalloc(v3d_job_types[queue].size, GFP_KERNEL);
> =C2=A0	if (!job)
> =C2=A0		return ERR_PTR(-ENOMEM);
> @@ -291,8 +312,9 @@ v3d_submit_add_job(struct v3d_submit *submit,
> enum v3d_queue queue)
> =C2=A0
> =C2=A0	kref_init(&job->refcount);
> =C2=A0
> -	job->client_stats =3D v3d_stats_get(v3d_priv->stats[queue]);
> +	job->client_stats =3D v3d_stats_get(stats);
> =C2=A0	job->global_stats =3D v3d_stats_get(v3d->queue[queue].stats);
> +	atomic_inc(&job->client_stats->pending_jobs);
> =C2=A0
> =C2=A0	submit->jobs[submit->job_count++] =3D job;
> =C2=A0

