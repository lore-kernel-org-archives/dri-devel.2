Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD468606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF28E10EB07;
	Sat, 12 Dec 2026 09:32:09 +0000 (UTC)
Received: from smtp3.hiworks.co.kr (smtp3.hiworks.co.kr [121.254.168.205])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 027E910E075
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 04:27:26 +0000 (UTC)
Received: from hi-smtp-node1 (unknown [172.18.0.2])
 by smtp3.hiworks.co.kr (Postfix) with ESMTPS id 4jmYLz0TvtzYmf8c
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:27:23 +0900 (KST)
Received: from hi-smtp-node1 (unknown [192.168.71.54])
 by hi-smtp-node1 (Postfix) with ESMTP id 4jmYLz0MrszQLYVv
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:27:23 +0900 (KST)
Received: from hi-total-node5
 (amphora-3294b420-308a-4b9e-8a1d-bf25580dae1f.openstack.gabia.io)
 by hi-smtp-node1 with ESMTP id dkmw6idkolieawua;
 Sat, 12 Dec 2026 13:27:23 +0900 (KST)
X-Authinfo: HIWORKS SMTP authenticated
 <nirvanah@nirvanahyj.com|114.203.237.180|nirvanah@nirvanahyj.com|261212132722_7945135581>
X-Hiworks-Remote-IP: 114.203.237.180
X-Hiworks-User: (SASL_USER) nirvanah@nirvanahyj.com
X-MailFrom-INFO: <country_code:KR|rbl_level:0>
Received: from [127.0.1.1] (unknown [114.203.237.180])
 (Authenticated sender: nirvanah@nirvanahyj.com)
 by hi-total-node5 (Postfix) with ESMTPSA id 4jmYLx4TlvzSq5kC;
 Sat, 12 Dec 2026 13:27:21 +0900 (KST)
From: Young-Jun Hong <nirvanah@nirvanahyj.com>
To: Steven Price <steven.price@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>,
 =?utf-8?q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexey Sheplyakov <asheplyakov@basealt.ru>,
 Vadim V. Vlasov <vadim.vlasov@elpitech.ru>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] drm/panfrost: let jobs opt in to all core groups
In-Reply-To: <20261106054210.2893230-5-nirvanah@nirvanahyj.com>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com>
 <20261106054210.2893230-5-nirvanah@nirvanahyj.com>
Date: Sat, 12 Dec 2026 13:27:21 +0900
Message-ID: <179704964131.4108664.16562513180674067083@nirvanahyj.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steve,

After reviewing the test results and the remaining userspace
requirements, I've decided to withdraw patch 4/4.
On the Mali-T628 MP6, enabling both core groups improved throughput from
25.68 to 37.56 GFLOPS (1.46x) with userspace filtering.
However, enabling both groups without the additional filtering rules
produced incorrect results in three tests:

* Read-modify-write (D8): lost updates in 10/10 runs
* TLS spill test: incorrect results in 2/5 runs
* CLBlast FP64 replay (P16): mismatches in 56/56 executions

One GPU fault was also observed.
With userspace filtering enabled, performance remained essentially
unchanged while all observed correctness failures and GPU faults were
reduced to zero.
These results suggest that the kernel opt-in alone is not sufficient.
Safe use of both non-coherent core groups also requires userspace rules
to keep certain workloads on core group 0.
I don't think it makes sense to merge the kernel opt-in before the
corresponding userspace support is ready.
I'll withdraw 4/4 for now and revisit dual-core-group support if the
necessary userspace changes can be developed and reviewed.

Thanks for your feedback.

Best Regards,
YJ
