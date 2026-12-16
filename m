Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FAB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=AiMKmFo/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A851112650;
	Wed, 16 Dec 2026 09:39:17 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CFEA112650
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:39:11 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jq84n68ySzKw5c;
 Wed, 16 Dec 2026 10:39:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797413945; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fsKsJml2c2l9QblgpgSZ3SJrit1gdfGDiRBzzU4ZIoY=;
 b=AiMKmFo/8YAfXZ8WX5jfUYnkQ0yJIufKysFLKdPJ67z92owIqQEU5ghCuEkfqNHWgP+nUR
 8VEhOGfj2qDN2KB8e8XyhTShNHPs8mTF6C4ya/VDSNAfMwrEe3UY4nslkHT3CnsNLW+Tq6
 VZD2rzkGu2JkAEuhBq485Nv8YYGVK+QEXAdXHA6a7jUgD5GaPKmFWytdP0YKl640dGK5m+
 wsO84L9Ls8sK5YErnnhM/BKyp2iYMRVtBRl4rBl/mItU239y0jhgv4Zz8A+2mzezZZOl7w
 FM4cur7/pCDFLm/RR1zYMGLxv9HdeSLRseUws3InFX47MOuS0b3rDNzdFuuIMw==
Message-ID: <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
Subject: Re: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
From: Philipp Stanner <phasta@mailbox.org>
To: Yi Lu <cod2643377464@163.com>, Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu	
 <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <ckoenig.leichtzumerken@gmail.com>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Tvrtko
 Ursulin	 <tvrtko.ursulin@igalia.com>
Date: Wed, 16 Dec 2026 10:38:58 +0100
In-Reply-To: <20261216043606.505-1-cod2643377464@163.com>
References: <20261216043606.505-1-cod2643377464@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: ba6c953a90ee3fb682c
X-MBO-RS-META: exgz1cx539j1oc1nefd1cstwsamgae7f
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Cc Tvrtko

On Wed, 2026-12-16 at 12:36 +0800, Yi Lu wrote:
> From: Yi Lu <amatri@whu.edu.cn>
>=20
> spsc_queue_push() updates queue->head via WRITE_ONCE(*tail, node) when
> pushing into an empty entity queue, and spsc_queue_pop() reads it via
> READ_ONCE(queue->head). However, spsc_queue_peek() performs a plain
> unmarked load of queue->head.

This random access being weird is known since quite a while, but no one
bothered to touch it. In fact, the entire spsc_queue is IMO undefined
behavior, and we were striving for removing it since quite a while:

https://docs.kernel.org/gpu/todo.html#replace-the-lockless-queue-with-a-loc=
ked-list

> When the scheduler worker pops the last job of an entity and subsequently
> calls drm_sched_rq_pop_entity() or drm_sched_can_queue(), it invokes
> spsc_queue_peek() without serializing against a concurrent producer
> calling drm_sched_entity_push_job(). That concurrent WRITE_ONCE() and
> plain load on queue->head constitutes a KCSAN data race, and callers

That sounds wrong to me. How can ACCESS_ONCE be related to a race? It
missing should be UB. I'm also not sure whether it makes any guarantees
in regards to ordering? It merely tells the compiler "don't optimize
this away".

Now if you think that there are real ordering issues, then this would
not suffice.

> dereference fields such as next_job->submit_ts and s_job->credits
> directly through the returned pointer.

Is an actual bug observed in the wild?

>=20
> Use READ_ONCE(queue->head) in spsc_queue_peek() to pair properly with
> spsc_queue_push() and preserve address-dependency ordering.
>=20
> Fixes: 1b1f42d8fde4 ("drm: move amd_gpu_scheduler into common location")
> Fixes: 27105db6c63a ("drm/amdgpu: Add SPSC queue to scheduler.")

Don't get me wrong, we could merge this as a precaution, it has upsides
and no downsides, but we could set clear (in the commit message)
whether we completely solve an issue with that or whether this fully
solves something or whether it's a "best effort improvement".


The ideal solution, of course, would be if we (wink wink) could help
Tvrtko with killing the spsc_queue for good.

https://lore.kernel.org/dri-devel/9198c9b7-0e57-4bef-b50b-70dcd5ab7c7a@igal=
ia.com/

(Tvrtko btw haven't forgotten your mail, I'm just jetlagged and
catching up with a billion emails)

Greetings,
Philipp
