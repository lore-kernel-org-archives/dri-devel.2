Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F9F606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRcwxVOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60C8410E30E;
	Thu,  3 Dec 2026 04:13:01 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3D3610E0AD
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 04:12:55 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-67db0791748so15798719d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 20:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271174; cv=none;
 d=google.com; s=arc-20260327;
 b=gvqtqXM6gB28eluV7Ny6eqSEDlhS3lGhdpjliaHKmekGRpuovZELLa3LEAtvMdBREe
 AEIEpkwG9JswEAXgpyHYZXBztwpgYVeUN5598DUy1wEehEKna88bIFb24m5RnLJqH7k3
 DVE6AvJUCXMm4I8upgGqz8ePbQ1PxNA8yNfe74hXu1J20uKf3zUa9S3fcGNo2i4tJ0Ep
 YUyWLLDxVK+2V2+D3E7IpR4VD3pVacx87OoBLopPW4sl5GPis9EAVkZVt9bLA1EsIyC3
 M30ZCc029zTGy+iUxpZKA1JT7XVjlmBBcC7lPBoLM57v9+WDBjVVKkI5gRgne4dVZCTY
 Jb8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
 fh=XIogsMmO4Yllx7mo2QETTHyhIp6m4WHtP8IscQUuBsY=;
 b=H1w0NzvtNlEB7pe5EaPpg9msCUbzSU7Bd7+prDYfjvdndMPY74ZHvrHkodmu0l8aDc
 p4sUTO9ICnMxeyK10SL6b8w3ltqzkInu6DqrMTEJ7EtUY45U383USx5Ldped7FDJRcy4
 9xmAcD/xbRpTfqwsiZFb2Uy0/ZBFU3mEEiebzZ+j6QgWeMWSVa1oIftmYU1Ui0zbAlH7
 hOkV3ntYlv41tTgTFAzgycO95oeSUV6OgOfLOoLu9sDLwT81YkKk5C2K87+JYcAnaysc
 /z+Wkj9zq+d0KplCfpxeyd84s7l0BoQPqE+HZ1W5hb64Y3wR1XxMisBuTIsKCbMJf82+
 4Y8A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796271174; x=1796875974; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
 b=KRcwxVOKrrE9IxkZwY7fcmIjdhRE11V2taHnv3RIiTYUqpWWMDHGQhN7sWJPVoo+No
 hUGsA5C/nwgVUId4zosQEMVsnPHiYOuwkWTIIGHS9DajbKsRpkoHULnBHAxKBH5NwBLz
 qbo6R6VuUNS6KYKkw0JraWcZfK5h2z0zh2/uwjo5IYNn3sgzjUnNHpSunK0+vAEQhx8K
 8k5a60E+rXDb+PwRhQUCqfZtGUJ6TqGr2DciWeFskPrBb8Yg0GWntDiLuNKA1CiRaje6
 uHP5cqN9WYJtOWzPRO4n21A4RCnARIEtWup04myE3dy+2fKu3oGLSI36l7iQNiJPpVQO
 j/fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796271174; x=1796875974;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
 b=F8kGe+xI21xyxlbckIG5cqoh6lGD3HBunnpclmjvj27YuVOC+gZ6dGxFP63hOup04v
 l1zOhMY6rKAnxHK6/cap4sb6gnp+IGlm5s3NbxIRsHKkDkXjFwD9FxujV8npxJaPWdvl
 mB3BMaBF+OOsQ1cuG2DzE5V87eW2m0t9uWT2WprmGBB+Jz0Zxuec5k2W2gz6w5zCb7K8
 31+5enab0YB7P3tbbSArRZg4nn9RdooQ4MHdinvp07hIkPwAR0Mblv23uOs+U5Z+oqUD
 crsRz2MpaJ5PeOcNZ0AgShcuipiJl+ZFkMeK6sYMiEv7W2q2026eUaipsX97qC6ayUkV
 L4XA==
X-Forwarded-Encrypted: i=1;
 AL+hErH16beGh1xFkwOo4Q7i5AMud917dbdkDACXboCQD+j1R/1Kv86c6ME2Xr0Yeulo5vvlKPmmrQfo3Gw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9gTDjXUK04EPh3smhKyOwj64fYT3Mz6L68ftrFbjbLHMDdA6+T
 9HT0z/+GP4k3mlcHTpLtbPXrn75g9JiSJMHi31B6rzhtYjaztok4F074ELJgcyNrWQDcBhOShAx
 gTh4HOC5QFUw275wSsPlTeWgiQ12TxdU=
X-Gm-Gg: AZFdTZds3/zICsxzpNmah+ecoA6r/3xDab+le0ZNy1VMqZFYnpGm6H7DptSbbV5Qp0q
 h40FOrU9HywVE0S/Hk+PoUsW1Bfcb2fp+yMKaiSYIjcND7d+v2cifWncnF4giZ02YGr8Sp2yl59
 xpdmW+GLkdoFGKujDMJfZATr/uGewnGO9H2bshdzHrvH/l18Zv2ho8EV/NSxf8+s1w0XBpab2Kz
 Jv+b0AS74Hec99EfusmWlzLN5w76q16VhB9l9mw9kBs58LyeyXrpABQZajAynTHXtvM3zk6bfI2
 nGzvKIAdr7oY6AF2NR2nbrJZRtwPyvOFH0EIo8h0Nisn8j2J91U5ky1WKIMJHtPEkLTAwGSW/DC
 9DAhuRnNeNPmiFZJKHLJjt/b3IUpAJZBmFNRnvwJywJH1t0SaXJw4bf3OkeM=
X-Received: by 2002:a05:690e:1c1b:b0:67d:b425:fb83 with SMTP id
 956f58d0204a3-67df43ce37dmr20008098d50.33.1796271174594; Wed, 02 Dec 2026
 20:12:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
In-Reply-To: <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 3 Dec 2026 13:12:42 +0900
X-Gm-Features: Aa3M54rwF9ZW0O5Dgo9GjVj_bRRMY_agEJuppIcdPpRvH-RTmBiXX7Qm4DME5-0
Message-ID: <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tvrtko,

On Thu, Dec 3, 2026 at 2:27=E2=80=AFAM Tvrtko Ursulin <tursulin@ursulin.net=
> wrote:
> > Strictly speaking you could give all schedulers to all entities, right?
> > Existing sched->score tracking *should* make sure different entities
> > submitting in turn get assign different schedulers via
> > drm_sched_pick_best().
> >
> > With that I am not sure you would need to complicate things with own
> > sched selection logic - sounds like it is partly implementing different
> > drm_sched_pick_best().

I think drm_sched_pick_best() can replace the part that picks the
core. I'll look into it, thanks.

> > In general, the problem with why a single entity does not work really i=
s
> > that drm_sched_entity_select_rq() has this artificial coupling
> > preventing run queue / scheduler changes while there are queued or
> > active jobs in the entity. In the ideal world it should work.
>
> Scratch this, I got confused due context switching. One entity shouldn't
> execute in parallel to itself is fundamental.

Yes. So an entity alone can't run jobs that don't depend on each other
concurrently on the cores of hardware like rocket.

I think drm_sched needs a new queue object, separate from the entity,
that orders jobs only by their dependencies:

- An entity orders its jobs in two ways:
  1. the dependency fences of each job
  2. the order in which the jobs were queued

- The problem is 2. Because of it, a job waits for the job queued before
  it even without a dependency, so rocket had to work around it with one
  entity per core.

- 1 can express 2: if each job depends on the previous one, we get 2.
  So an interface that orders jobs by 1 alone is the more general one.

I also think drm_sched should provide this, as other multi-core
accelerators need the same (e.g. the thames driver). I only did it in
rocket to start small.

Please let me know if I got anything wrong so far. Otherwise I'll send
an RFC.

--=20
Thanks,
Gyeyoung
