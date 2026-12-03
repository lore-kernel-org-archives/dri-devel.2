Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544CA606B1EE
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SNFkVELO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DA0810E6C4;
	Thu,  3 Dec 2026 12:05:24 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7458A10E6C4
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796299516;
 bh=qZ3kZVE4xDTiIxW4eCow61uvoclXEMhhjXCKnpoM1j0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=SNFkVELOumAOqDbVzNkGSr493cyUQygxgAbZfEX+LC3J9BgInJ0Rtcb+nosqmvZmG
 bI48YiCTI2NIt4Rc7VyqEeaAmKl/5byUtuSh/WEFXRbP0wO9Xebmo/2AdDG87o0uw0
 JI724OXl0N6PdeTocx2q3zdtv/+gIf798KYBfvqNcixqxN8BEyY/4DmH2kZSv/iuM+
 AobjBqyeQYH8ywfebwuHYgn5CNnfrxkge9ZfUp8W0kSdHHgkstZyt9SYOgJcNLUixR
 BiK9tQZPNKOSvjHkegBoi6uZ+4fVonrpmybv9YIC5LcA933SvISD/ztlyOLHcwL17u
 BuJ9Fjrwhyl8w==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id DDB0217E05F2;
 Thu, 03 Dec 2026 13:05:15 +0100 (CET)
Date: Thu, 3 Dec 2026 13:05:02 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Xianzhong Li <xianzhong.li@nxp.com>
Cc: Tvrtko Ursulin <tursulin@ursulin.net>, Steven Price
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal
 <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Message-ID: <20261203130502.3956873e@fedora1.home>
In-Reply-To: <PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
 <287283e4-261b-4ebb-92a5-14d5d2a2b443@ursulin.net>
 <20261203103833.0f99048a@fedora1.home>
 <20261203111718.76144d52@fedora1.home>
 <PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 10:38:54 +0000
Xianzhong Li <xianzhong.li@nxp.com> wrote:

> Hi Boris,
> 
> I finished patch v4 patch verification with glmark2 on NXP i.MX952(GPU: Mali-G310-V2@1GHz, CPU: 4xA55@1.7GHz),
> There is 7.33% improvement with patch v4, a little better than patch v1 and v2, see per-scene improvement as below
> 
> TOTAL: [1591,1596,1593.50] -> [1708,1712,1710.25], +7.33%
> [build] use-vbo=false: [1512,1544,1528.00] -> [1497,1523,1510.00], -1.18%
> [build] use-vbo=true: [2797,2818,2807.50] -> [2877,2945,2909.25], +3.62%
> [texture] nearest: [2813,2835,2824.00] -> [2907,2966,2941.75], +4.17%
> [texture] linear: [2794,2798,2796.00] -> [2905,2972,2947.00], +5.40%
> [texture] mipmap: [2848,2860,2854.00] -> [2931,3032,2977.50], +4.33%
> [shading] gouraud: [2131,2138,2134.50] -> [2416,2431,2423.00], +13.52%
> [shading] blinn-phong-inf: [1939,1941,1940.00] -> [2209,2211,2210.00], +13.92%
> [shading] phong: [1497,1502,1499.50] -> [1671,1676,1674.00], +11.64%
> [shading] cel: [1355,1358,1356.50] -> [1496,1501,1499.50], +10.54%
> [bump] high-poly: [873,874,873.50] -> [936,938,937.25], +7.30%
> [bump] normals: [2914,2950,2932.00] -> [3021,3084,3057.25], +4.27%
> [bump] height: [2773,2843,2808.00] -> [2880,2906,2893.25], +3.04%
> [effect2d] 3x3: [1115,1116,1115.50] -> [1214,1220,1217.75], +9.17%
> [effect2d] 5x5: [418,419,418.50] -> [433,434,433.75], +3.64%
> [pulsar]: [2392,2425,2408.50] -> [2507,2540,2521.00], +4.67%
> [desktop] blur: [326,326,326.00] -> [423,425,424.00], +30.06%
> [desktop] shadow: [1067,1073,1070.00] -> [1189,1219,1203.00], +12.43%
> [buffer] map (non-interleave): [204,208,206.00] -> [205,207,206.00], +0.00%
> [buffer] subdata (non-interleave): [202,206,204.00] -> [207,208,207.25], +1.59%
> [buffer] map (interleave): [324,330,327.00] -> [321,323,322.50], -1.38%
> [ideas]: [577,580,578.50] -> [559,563,560.75], -3.07%
> [jellyfish]: [760,760,760.00] -> [800,807,804.50], +5.86%
> [terrain]: [56,57,56.50] -> [58,61,60.25], +6.64%
> [shadow]: [1169,1175,1172.00] -> [1387,1395,1391.75], +18.75%
> [refract]: [163,163,163.00] -> [174,177,176.00], +7.98%
> [conditionals] 0/0: [2678,2702,2690.00] -> [2788,2863,2829.75], +5.20%
> [conditionals] 5/0: [1934,1934,1934.00] -> [2194,2201,2197.25], +13.61%
> [conditionals] 0/5: [2679,2705,2692.00] -> [2799,2842,2819.75], +4.75%
> [function] low: [2384,2387,2385.50] -> [2565,2596,2578.75], +8.10%
> [function] medium: [1501,1502,1501.50] -> [1669,1677,1674.25], +11.51%
> [loop] fragment-loop=false: [2351,2355,2353.00] -> [2558,2573,2565.75], +9.04%
> [loop] fragment-uniform=false: [2354,2359,2356.50] -> [2553,2576,2562.00], +8.72%
> [loop] fragment-uniform=true: [1562,1562,1562.00] -> [1746,1752,1749.50], +12.00%
> 

After a few more runs on my side, I can say that scenes with relatively
high scores are just too erratic to be a useful comparison point
(significant diffs between runs on the same setup). The most
interesting ones are probably the ones with lower FPS (terrain, refract,
...), and on some of those, I can definitely see an improvement
(terrain, for instance, seems to get a 40+% boost on my rk3588 setup).
I've also run gfxbench(gl_manhattan), and got a reproducible 6-ish %
improvement there. So yeah, I confirm the container unwrapping is
helping some GL workloads, and for those which are not helped, I
couldn't spot a diff above the usual noise we see between runs.
