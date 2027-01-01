Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33B6606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=PaRsGry7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3596E10E94D;
	Fri,  1 Jan 2027 01:48:30 +0000 (UTC)
X-Greylist: delayed 600 seconds by postgrey-1.36 at gabe;
 Fri, 01 Jan 2027 01:48:23 UTC
Received: from outbound.ci.icloud.com (ci-2007f-snip4-11.eps.apple.com
 [57.103.88.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B42C10E94D
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 01:48:23 +0000 (UTC)
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id
 4E8C518001D7; Fri, 01 Jan 2027 01:33:00 +0000 (UTC)
X-ICL-RepId: 01a2cee0-f9fb-75e5-acd8-99b8b05916ce
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai;
 t=1798767181; x=1830303181; bh=s08lp1GebAxiMCYlqRWoSYyQUm6sseiXjZe5Ii4imKk=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=PaRsGry7Z9qKsKSS7ceOoyfnEEWx8sgJv6zLXPgu48RnI9H25rLs3a/u9tYbcLHi1zUG4GMk/b6Ep/QMYdrzKpSJb2O6/0yfHIx3u4X2r1mw8cxK6LQJQoKvo6H0jUC0bAuUiSzeaV1943TETbyM0Mu1IBd4QLsfFE6evJrEwIyUeyZ3lsznZLz1uTbb3ftX9CdfvHRqF/OJpDbCWnHn8JvfzIm2i6rkq1H2keY4yLIfdwbU6dttOC45zVSzLAzkp/Zet5bZksa4C/2cUkn50q0f2oJp9A6s79Un+8mblcOVoEhTmeWw+Qg5eB0VS/CeUxSbIy8690o5t/WGnmeafQ==
mail-alias-created-date: 1440949576000
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id
 B084B180018F; Fri, 01 Jan 2027 01:32:58 +0000 (UTC)
From: Aleksei Riapolov <tsbol@icloud.com>
To: Melissa Wen <mwen@igalia.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/v3d: Don't arm a job timeout for the CPU and cache-clean
 queues
Date: Fri,  1 Jan 2027 05:32:55 +0400
Message-ID: <20270101013255.13375-1-tsbol@icloud.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Uv6bTfIy_sTKeotsnosAB65mDqsvOw62
X-Authority-Info-Out: v=2.4 cv=UNZIjyfy c=1 sm=1 tr=0 ts=6b37024c
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=YY_-XKmoFe4A:10 a=x7bEGLp0ZPQA:10
 a=RjkQatE54OUA:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=Ov8Tim2OtLt7Q1VHhWno:22 a=VwQbUJbxAAAA:8
 a=v3ZZPjhaAAAA:8 a=c6Yztzlhs1MeDkyAZccA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAwNSBTYWx0ZWRfX/t92SKWQR7dt
 y5uhVQSwuKwUp7gH0wtQl09Y5OJRKmuStxnnaaKlaBNW0AY1eZ/v0QC2QDwR7a3VCvqy1gBv+kI
 gdSkfiP1VTT2e5NCNagEc452PuYx8uA=
X-Proofpoint-ORIG-GUID: Uv6bTfIy_sTKeotsnosAB65mDqsvOw62
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAwNSBTYWx0ZWRfX/i9r/lzVFxlN
 7E70jbK0GjGABEbv/TrVpCT9wgRHGs99z0JxxdD+d4iP8s6ftO4WQK1ZnRAm3TSsngaNEL4cGfL
 HPwgNzIMo0Hke5TJlsHsCO6ptOY3gFkO+FULowJCqVWVK9LjEfD1jRunQYVWujqxr31WKxbHA1B
 o1oHyu9CO/R/Scy/odXmprlYBXmKId4QqmVSL2O7wI42pKDchQ89i8lEXg3Ae4BNgCT0j2aVfar
 pLp/2hCW/LuTRfgdGN6fno7G3ujPeMV7IgHOSNShDezNww4wB1+ykXqIpEdma7zDvndxefblBb5
 VE7tlcJJSFyRVtcINcbFyVMSt8fOERoQ6PYbyCHekq/BmWI09gs137t3lk51WM=
X-JNJ: AAAAAAABkLl8mvUzEK4kV1uN77wGteOXng8zw6YHnx4WQ01R3MYzLSuaeDb6/lf43/Foro
 Fm+O0m9MbLS3jp4GMHSqGp8X1L4WL+doLDooBhe0GN0CAVvEmTenLZ4OQ+G3scqgRdqzxs
 JSxNARzJAMfsepX2Q18QRagz40PZLJzguSoeIWrbkkM5lyDZUuX2zrvx7yXzd3wHuX+eie
 q/zuhQTDzadHJehPUeuo++hL2kmf2fT9aZR5isFEjxTr+y2tkQY1Q6nAkFM0zyHd4tgezH
 rIMMYQ5BVu1FdVen4bLydlBytK+7YLCP8UlaO12LsJAj6epRCVzRrGnAV226pvYliVq28f
 nYfbAE4QCbUi/1zv2eEERSsxqoIzZWD1BxhLfXeRf88FbgKByc+yo5PNnZ1BJkcslsN4aE
 Umd1DMEgYzour0e7eZgY5occ3hSJsKCC2KDGjgndz1QoyBKWIh2UaVvYNoYAkxt91G3lO4
 3iv0S/vboUJ6WtckMBHU2iiHwWbPNZGWgUeNmSdL/amlzXUgG+xCQZmNxGmU++NpAHd98n
 IRn5QOfzeU8ceqt+EgoISOJKSjf9zNcuPdvYn5MZejNG5mRIMmag5ev3sLZXh1TYSMqjCJ
 AZ+3+Mak1Av/ciP/apNTVqWrA1yNCWyNknsfNuVLGeRhD25gJl/ZFD+bxifwJTGc1GAf4r
 VE6wxB+dOiZcEKdEskWLPsfLYcyMK0znTpvjDu5kIRLLbuE0K2mzcrw5avKOIVBwhhZeiv
 JD/tJtuLaUMkZcfOlwmd91NLW/cwoSyl7fJzzIEE33DD6GZquTgn5dIwonLGcD99w5Kv6i
 ErDHQsnYx5GaJRtjz8i7KET4uF9HwqdajglVJhpYqXzl2HswOftrh0T293H2kxo+94KWY9
 KZATBmOcbha4D1WavCHLcsgxmiBfW++kb0vvMs+eR0AbXIVuUqWyAbd/dSx14LlgI354vq
 lfBkkgc406lzTILpDPeS5r+Laypkov5WSwPgUJkEmiFQwlCdIqyHSo0EKy7vLFE+7eYYPR
 +AGEoNHe4lN3mU9IrLagjWDNBU5LVCIUhtdzmB+AL+bcCVbeXhXwYxAa1h6PgzyXvVNnW3
 +5avoNkj6RzB0hOlxCGaBlN44d2sbQAgjWVspt9vwTZVOWu8f30CXS4fhJh75ZJufykJ+/
 YwLzgcUKmoHh7ag/QvQEKDg0CIEdIRDpLAk2W+GQH8oOy9FM/1bg0+80aqiwBPoK5QxwPq
 iX+dymk7i3GzIA==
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CPU and cache-clean schedulers run their jobs synchronously in
run_job() and have had no ->timedout_job since commit 78fe02d090d3
("drm/v3d: Synchronous operations can't timeout"), yet
v3d_queue_sched_init() still arms a 500 ms timeout for every queue.

Because run_job() and the timeout work run on different workqueues, a
job that takes longer than 500 ms lets the timeout fire while it is
still running, which leads to a kernel panic. An unprivileged client
triggers this with a single COPY_TIMESTAMP_QUERY CPU job, whose query
count is unbounded.

Fixes: 78fe02d090d3 ("drm/v3d: Synchronous operations can't timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Aleksei Riapolov <tsbol@icloud.com>
---
Reproduced and fixed on a Raspberry Pi 5 (BCM2712), v3d 7.4.0, 16 KiB
pages, PREEMPT: a COPY_TIMESTAMP_QUERY CPU job of ~4 million queries
runs ~790 ms and panics in drm_sched_job_timedout(); rebuilt with this
patch, the same job and larger ones (up to ~2.7 s) complete and the
machine stays up. The bin/render/TFU/CSD queues keep their 500 ms
timeout.

Built on drm-misc-fixes with W=1 (no warnings); applies to mainline and
rpi-7.4.y as well.

 drivers/gpu/drm/v3d/v3d_sched.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index cc4e6d0dddab..b1e3b3c3a351 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -842,6 +842,14 @@ v3d_queue_sched_init(struct v3d_dev *v3d, const struct drm_sched_backend_ops *op
 	args.ops = ops;
 	args.name = name;
 
+	/*
+	 * CPU and cache-clean jobs run synchronously in run_job() and have no
+	 * timeout handler; arming a timeout would make drm_sched_job_timedout()
+	 * call a NULL ->timedout_job, so leave it disarmed for those queues.
+	 */
+	if (!ops->timedout_job)
+		args.timeout = MAX_SCHEDULE_TIMEOUT;
+
 	return drm_sched_init(&v3d->queue[queue].sched, &args);
 }
 
-- 
2.47.3

