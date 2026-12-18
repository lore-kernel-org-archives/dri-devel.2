Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B8606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYPzH8x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F0F710F0EB;
	Fri, 18 Dec 2026 04:44:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C932B10F09C;
 Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99CDB41861;
 Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E37C1F000DB;
 Fri, 18 Dec 2026 04:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797569090;
 bh=WwjbUkZUg3rfRxoGJYRk0gV6b9YiU78td0imVrl8Q5A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZYYPzH8xyRf885ffv7BglVFqhHcR46F5UxiyW75GzmaK5NA+Yx5YVi6/7grhs9FI+
 WiZS2lcDzWE0IVWPX/RVutS6EFvc5dine0V9sePFa82dPZH16KvNrYnVSeKgh9hSzC
 j3lymOnHSt/hotce+JkNJhV+ZfdcGaNF9i+WeQt1S0v1AROHgAIIceU4dPB3Jp67bV
 GyAJPsXRHteU510qpYEXZIRMgSC6Bf4CXQyzbjljXayaEhfqdND0vMq2ynNPjcpD1J
 pjnB+wxaBlWO+0pIRS7Mh/gEGEJXZRqEHcD27PAEt8LqnH+b+o/ot8bW0lNlhoFdcb
 LhZ0YVdNPp5wg==
Message-ID: <sashiko-outbox-276723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own
 MIGRATE invalidations
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>,
 "Balbir Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>,
 "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>,
 "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261217044208.3464597-12-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-12-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:49 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/test_hmm: uninterruptible ioctl_mutex held across copies
  and uffd
--

commit 91351e489d4b90819a907122f344974d2d2dfbfe
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

lib/test_hmm: skip only a dmirror's own MIGRATE invalidations

This commit records the task running a migration in struct dmirror so
that only that dmirror's own MMU_NOTIFY_MIGRATE invalidations are
skipped, serializes ioctls per dmirror with a new ioctl_mutex, and maps
the backing page for device private pages in dmirror_do_fault().

> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 545e4d39e6214..914dc212f53e2 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c

[ ... ]

> @@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file=
 *filp,
>  	cmd.cpages =3D 0;
>  	cmd.faults =3D 0;
> =20
> +	mutex_lock(&dmirror->ioctl_mutex);
>  	switch (command) {
>  	case HMM_DMIRROR_READ:
>  		ret =3D dmirror_read(dmirror, &cmd);
> @@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file=
 *filp,
>  		ret =3D dmirror_read_unlocked(dmirror, &cmd, 0);
>  		break;
>  	default:
> -		return -EINVAL;
> +		ret =3D -EINVAL;
>  	}
> +	mutex_unlock(&dmirror->ioctl_mutex);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can holding an uninterruptible dmirror->ioctl_mutex across the entire
ioctl switch cause unkillable hangs or a deadlock?

dmirror_read_unlocked() passes a zero timeout to
hmm_range_fault_unlocked_timeout(), which can wait indefinitely on a
userfaultfd handler, and copy_from_user()/copy_to_user() in other ioctls
can similarly stall on userfaultfd-backed memory.

While that thread holds dmirror->ioctl_mutex, any other thread calling an
ioctl on the same fd blocks in uninterruptible sleep, cannot be killed,
and can trigger hung-task warnings.  If the userfaultfd handler itself
issues an ioctl on that fd, it deadlocks permanently.

Since only dmirror_migrate_to_device() sets dmirror->migrating, an
exclusive mutex around the whole switch also unnecessarily serializes
concurrent non-migrating ioctls on the same fd.  Using a killable
rw_semaphore (write-locked only for migrations) or keeping the lock out
of user copies and unbounded waits would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D11
