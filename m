Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6C606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRiwSv50
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6F6910E1C4;
	Fri,  1 Jan 2027 06:26:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E23010E1C4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 06:26:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 00C534226F;
 Fri,  1 Jan 2027 06:26:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A101F000C4;
 Fri,  1 Jan 2027 06:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798784805;
 bh=uY+UOH9GNfocdPUcFTpg3/+hzv0IacdKlwDoa768yqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eRiwSv50kd1d733EmGsccibL4+pGE6WlhRkjxcGCZJJBQIh3lBg9zYLU5aBK26cP2
 coLZ78e+f009wnTyZMQqJWRIG/5tCWOD8On64rJL4+3Nsoke1xiBrBonfPKToOE3Ep
 iiBW6omyYdYsjOj/4kenMs983RW54HTBD+VVNM2UIIAwAhi969ag0Em7aJRzsDkpUO
 wIWXdNILeDDBM7Nl5+lKC6A/av0AXiT5N66bfY9F1P5CduMYlshoAcV6xqTkYTZOTR
 0H6dv1eXkc3VUrOAd2p4LatRIcBoRJ1x895jirUE3C+bnqnDkH5NKUYCsmFf+wlleT
 c0ulKchTUaDUA==
Message-ID: <sashiko-outbox-294534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cgroup/dmem: Respect protection if only the root cgroup
 is shared
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>
Cc: dri-devel@lists.freedesktop.org, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com
In-Reply-To: <20270101-gift-61-0101-113931-v1-1-c70e2a329dc1@gmail.com>
References: <20270101-gift-61-0101-113931-v1-1-c70e2a329dc1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 06:26:45 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup/dmem: full root CSS walk per BO in
  dmem_cgroup_state_evict_valuable()
--

commit 25af5486caae97dd5d800311b06690fe3f099096
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

cgroup/dmem: Respect protection if only the root cgroup is shared

This commit removes the early return for a root limit_pool in
dmem_cgroup_state_evict_valuable() so that dmem.min and dmem.low
protection is evaluated when the common ancestor is the root cgroup.

> diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
> index d49ed5d4a9237..ad143f45da42e 100644
> --- a/kernel/cgroup/dmem.c
> +++ b/kernel/cgroup/dmem.c
> @@ -365,9 +365,6 @@ bool dmem_cgroup_state_evict_valuable(struct dmem_cgr=
oup_pool_state *limit_pool,
>  		return true;
> =20
>  	if (limit_pool) {
> -		if (!parent_dmemcs(limit_pool->cs))
> -			return true;
> -
>  		for (pool =3D test_pool; pool && limit_pool !=3D pool; pool =3D pool_p=
arent(pool))
>  			{}

[Severity: Medium]
Does removing this early return introduce a full root CSS tree walk per
buffer object during TTM eviction?

When evictor and evictee are in different top-level cgroups,
ttm_lru_walk_for_evict() -> ttm_bo_evict_cb() passes the root pool as
limit_pool on every buffer object under its dma_resv lock, so
dmem_cgroup_calculate_protection() walks the entire root dmem CSS tree:

kernel/cgroup/dmem.c:dmem_cgroup_calculate_protection() {
	...
	css_for_each_descendant_pre(css, &limit_pool->cs->css) {
		...
		list_for_each_entry_rcu(pool, &dmemcg_iter->pools, css_node) {
			if (pool->region =3D=3D limit_pool->region) {
				found_pool =3D pool;
				break;
			}
		}
		...
		page_counter_calculate_protection(
			climit, &found_pool->cnt, true);

		if (found_pool =3D=3D test_pool)
			break;
	}
	...
}

Across an eviction scan, this turns the per-buffer check into an
O(buffers * cgroups * regions) traversal under rcu_read_lock() and
dma_resv.

In addition, page_counter_calculate_protection() unconditionally writes
emin and elow on every active cgroup visited, even in unrelated subtrees
with zero protection.  Since emin and elow share a cacheline with
min_usage and low_usage, this bounces cachelines against charge paths.

Since page_counter_calculate_protection() only depends on counter and
counter->parent, walking just the pool_parent() ancestor chain from
limit_pool down to test_pool would avoid both the full tree scan and the
unrelated cacheline writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-gift-61-01=
01-113931-v1-1-c70e2a329dc1@gmail.com?part=3D1
