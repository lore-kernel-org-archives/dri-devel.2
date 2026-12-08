Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF85606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CLTYJUCz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFF1D10FC07;
	Tue,  8 Dec 2026 15:44:07 +0000 (UTC)
Received: from proxy25214.mail.163.com (proxy25214.mail.163.com
 [103.129.252.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F6C910E4A9;
 Tue,  8 Dec 2026 14:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zm
 wp+azBZuHFlmuqyfUxCZmMXNitQ/ls5fG7sbdJwg0=; b=CLTYJUCzP/rh7nzQqt
 jSJ/C4q3Di07cYsocCcvugjkP/Svf6Wwdn95s4F7aHcWF/FCTjxRI0moJKZIEQF3
 uiVK0TcDoq1qw8bakzFuhzFT2/qPLgj6KMtef8yrytiF0kISc0Db5nugqtZPNqxu
 6dimjNU0JTi+4IPSjgpFQkXw8=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wD339avGBhrplMvMw--.43656S2; 
 Tue, 08 Dec 2026 22:48:17 +0800 (CST)
From: GuangFei Luo <luogf2025@163.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, GuangFei Luo <luogf2025@163.com>
Subject: Re: [PATCH] drm/i915: fix slab UAF when unloading the module
Date: Tue,  8 Dec 2026 22:47:59 +0800
Message-Id: <20261208144759.1001-1-luogf2025@163.com>
X-Mailer: git-send-email 2.37.3.windows.1
In-Reply-To: <20261208095737.1872-1-luogf2025@163.com>
References: <20261208095737.1872-1-luogf2025@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD339avGBhrplMvMw--.43656S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrW7Kry3WFy7GrW5XrW8Zwb_yoW5Ww15pF
 WIgFyUtr4kJr1Iqr97JF17uFW3CrZ5tF15u34kKrsruw1qyw1vyFn2y343WFyYkrs5uwsF
 vwnIg34aqryjqF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU4WlDUUUUU=
X-CM-SenderInfo: poxrwwisqskqqrwthudrp/xtbC9RITrGsYGLK4sgAA3L
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Please ignore the patch below.  It does not fix a real problem, and I
would like to withdraw it.

  Subject: [PATCH] drm/i915: fix slab UAF when unloading the module
  Message-Id: <20261208095737.1872-1-luogf2025@163.com>
  https://lore.kernel.org/intel-gfx/20261208095737.1872-1-luogf2025@163.com/

What I got wrong:

1) kfree_rcu() and kvfree_rcu() are the same macro, not two different
   mechanisms:

     include/linux/rcupdate.h:1084:
       #define kfree_rcu(ptr, rhf) kvfree_rcu_arg_2(ptr, rhf)
     include/linux/rcupdate.h:1085:
       #define kvfree_rcu(ptr, rhf) kvfree_rcu_arg_2(ptr, rhf)

   My patch claimed that kmem_cache_destroy() only covers kvfree_rcu()
   and therefore misses the kfree_rcu() in i915_vma_free().  There is
   nothing to miss, they are the same thing.

2) kmem_cache_destroy() does wait for the in-flight kfree_rcu() calls
   on the cache it destroys:

     mm/slab_common.c:542:
       /* in-flight kfree_rcu()'s may include objects from our cache */
     mm/slab_common.c:543:
       kvfree_rcu_barrier_on_cache(s);

   and with CONFIG_KVFREE_RCU_BATCHED (default, mm/Kconfig:168):

     mm/slab_common.c:2199:
     void kvfree_rcu_barrier_on_cache(struct kmem_cache *s)
     mm/slab_common.c:2202:
       deferred_work_barrier();
     mm/slab_common.c:2204:
       if (cache_has_sheaves(s)) {
     mm/slab_common.c:2206:
         flush_rcu_sheaves_on_cache(s);
     mm/slab_common.c:2210:
       rcu_barrier();
     mm/slab_common.c:2211:
       __kvfree_rcu_barrier();

   That drains the RCU sheaves of this cache, waits for the RCU
   callbacks and for the batched kfree_rcu() queue.  The
   !CONFIG_KVFREE_RCU_BATCHED variant (mm/slab_common.c:1358) is
   deferred_work_barrier() plus rcu_barrier() and covers kfree_rcu()
   as well.

   i915_vma_module_exit() (i915_vma.c:2310) calls
   kmem_cache_destroy(slab_vmas), so slab_vmas is drained before it is
   destroyed.  The rcu_barrier() my patch adds is a second, redundant
   barrier.

3) My claim that the device release path does not reliably do an
   rcu_barrier() was wrong too:

     drivers/gpu/drm/i915/i915_gem.c:1129:
     void i915_gem_drain_workqueue(struct drm_i915_private *i915)
     drivers/gpu/drm/i915/i915_gem.c:1135:       rcu_barrier();

     drivers/gpu/drm/i915/gt/intel_gt.c:841:
       /* We need to wait for inflight RCU frees to release their grip */
     drivers/gpu/drm/i915/gt/intel_gt.c:842:       rcu_barrier();

   Both are unconditional.  I looked at the callee and missed that the
   callers do not make them conditional.

The review comments on that patch were right.  The note that the
Fixes: tag does not apply appears to come from a tree checked out
before 4cd3c5bdf167: on v7.4-rc6 (HEAD 292ac9b693fa) that commit is an
ancestor, i915_vma.c:70 is kfree_rcu(vma, rcu); and i915_vma_types.h:251
has the matching struct rcu_head rcu;.

Sorry for the noise, please ignore the patch.

GuangFei Luo

