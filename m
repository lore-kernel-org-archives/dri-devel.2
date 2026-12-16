Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06238606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDeJ8rKM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5034F10E2DC;
	Wed, 16 Dec 2026 10:12:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4411210E381
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=i5e4+bI35aOOS7x60gHA8ELsZwgWyv+/rhmkT/wualk=;
 b=dDeJ8rKMfvXlKSbsO6XGeHej+p1vO4D77ha1/zZR6XsQvz2ZHZV80fW7iELsBP
 /rL82WK2FpyHAS063ACkHwQ/oq3yXNQgcs+/b3XKgFKh6id3Lv/rCARdPZBRYMwE
 VWHC+6L8rK2wTpd/zFF7ywzOCFYZ8+UlBFo0wJoR4iyno=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3H+7DYyJroJ4HQQ--.15771S2; 
 Wed, 16 Dec 2026 18:11:15 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Philipp Stanner <phasta@mailbox.org>
Cc: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Christian =?utf-8?q?K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>
Subject: Re: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 18:11:17 +0800
Message-ID: <179741587709.401.8695780451919498006@163.com>
In-Reply-To: <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
References: <20261216043606.505-1-cod2643377464@163.com>
 <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3H+7DYyJroJ4HQQ--.15771S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1fCw47KFW7ur4rXF48tFb_yoW8AF4xpF
 W7tF9rGF4kJrWfKF1kGa1UuFy5Ars5JFyYqr1fGFykAF45Z3Z3Zr4ftryxXF1UXr1qy34F
 vrWFgF9Iy3ZxZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRt8nwUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0gNsWmsiY8NvVgAA33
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 10:38:58 +0100, Philipp Stanner wrote:
> That sounds wrong to me. How can ACCESS_ONCE be related to a race? It
> missing should be UB. I'm also not sure whether it makes any guarantees
> in regards to ordering? It merely tells the compiler "don't optimize
> this away".
>
> Now if you think that there are real ordering issues, then this would
> not suffice.
...
> Is an actual bug observed in the wild?
...
> Don't get me wrong, we could merge this as a precaution, it has upsides
> and no downsides, but we could set clear (in the commit message)
> whether we completely solve an issue with that or whether this fully
> solves something or whether it's a "best effort improvement".

Hi Philipp,

Thanks for the review!

- No actual bug or crash was observed in the wild; this was spotted via
  static inspection of spsc_queue.

- You are completely right about READ_ONCE() and the v1 commit message:
  READ_ONCE() does not provide general CPU memory ordering, and we are
  not claiming an active ordering bug here. Moreover, on current
  mainline (since commit 2ab510e63197 ("drm/sched: Fix virtual runtime
  race")), entity->lock and rq->lock already serialize the
  empty-to-non-empty transitions on entity->job_queue.

- As you noted, the point of marking the load in spsc_queue_peek() is
  purely to avoid an unmarked plain C load (compiler load
  tearing/reloading UB if ever invoked concurrently with a first-element
  push) and keep spsc_queue_peek() consistent with spsc_queue_push() and
  spsc_queue_pop() while spsc_queue is still around.

I will send a v2 shortly with the commit message rewritten to state
clearly that this is a precautionary, best-effort improvement (and with
the Fixes: tags dropped accordingly).

Best regards,
Yi Lu

