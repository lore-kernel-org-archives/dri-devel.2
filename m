Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C47606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fa9KUk5b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17A5F10EFF9;
	Mon, 28 Dec 2026 17:14:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 419A210EFF6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:14:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B47D1609F5;
 Mon, 28 Dec 2026 17:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66501F000DA;
 Mon, 28 Dec 2026 17:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478041;
 bh=cAmDwS1xFbjfbh0Uy1KYDL8Noznqipn1DG1OdChe37g=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=fa9KUk5bhTc5Y0mUGteP1/tuBydGYRpqIQv2Ab67QdaBgifminVGtqYLfm6gS8Ptb
 IRBCx8/7K7VpsDlzUIh8iIE+ObHp6Vi/gbZneP/oAis+kSgsktJ7Os+42lDJPZIBO3
 8SzORi4B0Kdcrvy+l5fNWuWA2jPoXuvYpEIeArJWsTF0Uco6YYvxYZLw10+xOKfSc4
 UTkIbap5wjZqmKH8GFXhVkvMu/DmcaufZ/XeH/8/Lv4ffQ7amOYAgAH5ZaLZLrV0q7
 k2zSLHVanUluxJrj3oKaY0M3ddZjb0N74T8wXvnWcQ092GVXHLffpv9uffNXZKUCqs
 WrJW+wBnfk+wg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/9] rust: DmaFence: Implement Deref for
 FenceContext
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-4-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-4-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796784.342738.14758976722833113629.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:15:28 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> A FenceContext carries data, which the user should be able to access.
> 
> Implement Deref for FenceContext.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

